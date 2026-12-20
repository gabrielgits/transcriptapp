/**
 * Transcript — Cloud Functions (replaces the Laravel API).
 *
 * Callables : startTest, submitTest, createUser, resetUserPassword, deleteUser
 * Triggers  : exams, tests, attendances, dailypoints, users, courses -> keep tests, stats and catalogue in sync
 * Scheduled : closeExpiredTests
 */
import { initializeApp } from 'firebase-admin/app';
import { getAuth } from 'firebase-admin/auth';
import { DocumentData, FieldValue, getFirestore, Timestamp } from 'firebase-admin/firestore';
import { setGlobalOptions } from 'firebase-functions/v2';
import { onDocumentCreated, onDocumentWritten } from 'firebase-functions/v2/firestore';
import { CallableRequest, HttpsError, onCall } from 'firebase-functions/v2/https';
import { onSchedule } from 'firebase-functions/v2/scheduler';
import { logger } from 'firebase-functions';

import { computeStats, gradeTest, isExpired, normalizePhone, OPEN_STATUSES, phoneToEmail } from './scoring';

initializeApp();
setGlobalOptions({ region: 'europe-west1', maxInstances: 10 });

const db = getFirestore();
const auth = getAuth();

type Role = 'student' | 'teacher' | 'admin';

// ---------------------------------------------------------------------------
// helpers
// ---------------------------------------------------------------------------

function requireAuth(req: CallableRequest): string {
  if (!req.auth) throw new HttpsError('unauthenticated', 'Sign in required.');
  return req.auth.uid;
}

/** Role of an ACTIVE account; inactive accounts have no role. */
async function getRole(uid: string): Promise<Role | null> {
  const snap = await db.doc(`users/${uid}`).get();
  if (snap.get('status') !== 'active') return null;
  return (snap.get('role') as Role | undefined) ?? null;
}

function asOptionalPhoto(value: unknown): string {
  if (value === undefined || value === null || value === '') return '';
  if (typeof value === 'string' && value.startsWith('https://firebasestorage.googleapis.com/') && value.length <= 2048) {
    return value;
  }
  throw new HttpsError('invalid-argument', 'Invalid photo URL.');
}

/** Throws unless the caller is admin, or a teacher of the given course. */
async function requireCourseManager(uid: string, courseId: string | undefined): Promise<Role> {
  const role = await getRole(uid);
  if (role === 'admin') return role;
  if (role === 'teacher' && courseId) {
    const course = await db.doc(`courses/${courseId}`).get();
    if (course.exists && course.get('teacherId') === uid) return role;
  }
  throw new HttpsError('permission-denied', 'Not allowed.');
}

function asString(value: unknown, field: string, maxLength = 256): string {
  if (typeof value !== 'string' || value.trim() === '') {
    throw new HttpsError('invalid-argument', `"${field}" is required.`);
  }
  if (value.length > maxLength) {
    throw new HttpsError('invalid-argument', `"${field}" is too long.`);
  }
  return value.trim();
}

/** Denormalised exam snapshot stored inside each test (matches ExamModel in the app). */
function examSummary(examId: string, exam: DocumentData) {
  return {
    id: examId,
    name: exam.name ?? '',
    status: exam.status ?? 'pending',
    time: exam.time ?? 30,
    courseId: exam.courseId ?? '',
    classeId: exam.classeId ?? '',
    classe: exam.classe ?? null,
    createdAt: exam.createdAt ?? Timestamp.now(),
  };
}

function testIdFor(examId: string, studentId: string) {
  return `${examId}_${studentId}`;
}

async function recomputeStats(studentId: string): Promise<void> {
  const [user, tests, attendances, dailypoints] = await Promise.all([
    db.doc(`users/${studentId}`).get(),
    db.collection('tests').where('studentId', '==', studentId).get(),
    db.collection('attendances').where('studentId', '==', studentId).get(),
    db.collection('dailypoints').where('studentId', '==', studentId).get(),
  ]);

  const stats = computeStats(
    tests.docs.map((d) => ({
      status: d.get('status'),
      score: Number(d.get('score') ?? 0),
      excludeFromAverage: d.get('excludeFromAverage') === true,
    })),
    attendances.docs.map((d) => ({ status: d.get('status') })),
    dailypoints.docs.map((d) => ({ point: Number(d.get('point') ?? 0) })),
  );

  await db.doc(`stats/${studentId}`).set({
    ...stats,
    studentId,
    courseId: user.get('courseId') ?? '',
    updatedAt: FieldValue.serverTimestamp(),
  });
}

/** Creates the per-student test documents (idempotent) for an open exam. */
async function provisionTests(examId: string, exam: DocumentData, studentIds: string[]): Promise<number> {
  if (studentIds.length === 0) return 0;
  const summary = examSummary(examId, exam);
  let created = 0;
  // Firestore batches are limited to 500 writes; each student = test + notification.
  for (let i = 0; i < studentIds.length; i += 200) {
    const chunk = studentIds.slice(i, i + 200);
    const refs = chunk.map((sid) => db.doc(`tests/${testIdFor(examId, sid)}`));
    const existing = await db.getAll(...refs);
    const batch = db.batch();
    existing.forEach((snap, idx) => {
      if (snap.exists) return;
      const studentId = chunk[idx];
      batch.create(snap.ref, {
        status: 'pending',
        score: 0,
        points: 0,
        examId,
        courseId: summary.courseId,
        exam: summary,
        excludeFromAverage: exam.excludeFromAverage === true,
        studentId,
        startedAt: null,
        createdAt: FieldValue.serverTimestamp(),
      });
      batch.create(db.collection('notifications').doc(), {
        studentId,
        courseId: summary.courseId,
        title: 'New test available',
        text: summary.name,
        state: 'new',
        type: 'test',
        date: FieldValue.serverTimestamp(),
      });
      created++;
    });
    await batch.commit();
  }
  return created;
}

// ---------------------------------------------------------------------------
// callables — tests
// ---------------------------------------------------------------------------

/** Port of TestController::startTest. Returns the questions WITHOUT the answer key. */
export const startTest = onCall(async (req) => {
  const uid = requireAuth(req);
  const testId = asString(req.data?.testId, 'testId');

  const testRef = db.doc(`tests/${testId}`);
  const testSnap = await testRef.get();
  if (!testSnap.exists || testSnap.get('studentId') !== uid) {
    throw new HttpsError('not-found', 'Test not found.');
  }
  if (!OPEN_STATUSES.includes(testSnap.get('status'))) {
    throw new HttpsError('failed-precondition', 'The test is not available');
  }

  const examId: string = testSnap.get('examId');
  const examSnap = await db.doc(`exams/${examId}`).get();
  // Only an exam the teacher has opened ('ongoing') hands out its questions.
  if (!examSnap.exists || examSnap.get('status') !== 'ongoing') {
    throw new HttpsError('failed-precondition', 'The exam is not available');
  }
  const startedAt = testSnap.get('startedAt') as Timestamp | null;
  if (startedAt && isExpired(startedAt.toMillis(), examSnap.get('time'), Date.now())) {
    await testRef.update({ status: 'missing', score: 0, finishedAt: FieldValue.serverTimestamp() });
    throw new HttpsError('deadline-exceeded', 'The time for this test is over');
  }

  await testRef.update({
    status: 'ongoing',
    startedAt: startedAt ?? FieldValue.serverTimestamp(),
  });

  const questions = await db.collection(`exams/${examId}/questions`).orderBy('order').get();
  return questions.docs.map((q) => ({
    id: q.id,
    question: q.get('question') ?? '',
    examId,
    order: q.get('order') ?? 0,
    answers: ((q.get('answers') as DocumentData[] | undefined) ?? []).map((a) => ({
      id: String(a.id),
      line: a.line ?? '',
      answer: a.answer ?? '',
      questionId: q.id,
    })),
  }));
});

/** Port of StudentsAnswerController::store. Grades server-side and closes the test. */
export const submitTest = onCall(async (req) => {
  const uid = requireAuth(req);
  const testId = asString(req.data?.testId, 'testId');
  const selectedRaw = req.data?.selectedAnswers;
  if (typeof selectedRaw !== 'object' || selectedRaw === null || Array.isArray(selectedRaw)) {
    throw new HttpsError('invalid-argument', '"selectedAnswers" must be a map of questionId -> answerId.');
  }
  const entries = Object.entries(selectedRaw as Record<string, unknown>);
  if (entries.length > 500) throw new HttpsError('invalid-argument', 'Too many answers.');
  const selected: Record<string, string> = {};
  for (const [q, a] of entries) {
    if (typeof a === 'string' || typeof a === 'number') selected[q] = String(a);
  }

  const testRef = db.doc(`tests/${testId}`);

  const result = await db.runTransaction(async (tx) => {
    const testSnap = await tx.get(testRef);
    if (!testSnap.exists || testSnap.get('studentId') !== uid) {
      throw new HttpsError('not-found', 'Test not found.');
    }
    // A test must have been started (startTest) before it can be submitted.
    const startedAt = testSnap.get('startedAt') as Timestamp | null;
    if (testSnap.get('status') !== 'ongoing' || !startedAt) {
      throw new HttpsError('failed-precondition', 'The test is not available');
    }

    const examId: string = testSnap.get('examId');
    const examSnap = await tx.get(db.doc(`exams/${examId}`));
    if (!examSnap.exists || examSnap.get('status') !== 'ongoing') {
      throw new HttpsError('failed-precondition', 'The exam is not available');
    }
    if (isExpired(startedAt.toMillis(), examSnap.get('time'), Date.now())) {
      tx.update(testRef, { status: 'missing', score: 0, finishedAt: FieldValue.serverTimestamp() });
      return { examId, expired: true, grade: { score: 0, correct: 0, total: 0 }, data: testSnap.data()! };
    }

    const questions = await tx.get(db.collection(`exams/${examId}/questions`));

    const key: Record<string, string> = {};
    const byId = new Map<string, DocumentData>();
    questions.docs.forEach((q) => {
      key[q.id] = String(q.get('correctAnswerId') ?? '');
      byId.set(q.id, q.data());
    });

    const grade = gradeTest(key, selected);

    for (const [questionId, answerId] of Object.entries(selected)) {
      const q = byId.get(questionId);
      if (!q) continue;
      const answers = (q.answers as DocumentData[] | undefined) ?? [];
      const chosen = answers.find((a) => String(a.id) === answerId);
      tx.set(testRef.collection('answers').doc(questionId), {
        id: questionId,
        studentId: uid,
        testeId: testId,
        answerId,
        correct: key[questionId] === answerId,
        question: {
          id: questionId,
          question: q.question ?? '',
          examId,
          answers: answers.map((a) => ({ id: String(a.id), line: a.line ?? '', answer: a.answer ?? '', questionId })),
          correctAnswerId: key[questionId],
          correctLine: q.correctLine ?? '',
        },
        answer: chosen
          ? { id: String(chosen.id), line: chosen.line ?? '', answer: chosen.answer ?? '', questionId }
          : null,
        createdAt: FieldValue.serverTimestamp(),
      });
    }

    tx.update(testRef, {
      status: 'finished',
      score: grade.score,
      correctCount: grade.correct,
      questionCount: grade.total,
      finishedAt: FieldValue.serverTimestamp(),
    });

    return { examId, expired: false, grade, data: testSnap.data()! };
  });

  return {
    id: testId,
    ...result.data,
    status: result.expired ? 'missing' : 'finished',
    expired: result.expired,
    score: result.grade.score,
    correctCount: result.grade.correct,
    questionCount: result.grade.total,
    createdAt: (result.data.createdAt as Timestamp | undefined)?.toDate().toISOString() ?? null,
    startedAt: (result.data.startedAt as Timestamp | undefined)?.toDate().toISOString() ?? null,
    finishedAt: new Date().toISOString(),
    exam: {
      ...result.data.exam,
      createdAt: (result.data.exam?.createdAt as Timestamp | undefined)?.toDate().toISOString() ?? null,
    },
  };
});

// ---------------------------------------------------------------------------
// callables — user management (replaces Backpack user/student CRUD)
// ---------------------------------------------------------------------------

/**
 * Creates an Auth account + users/{uid} profile.
 *  - students log in with phone + password (synthetic e-mail)
 *  - teachers/admins log in with a real e-mail + password
 * Admins can create any role; teachers can only create students in courses they teach.
 */
export const createUser = onCall(async (req) => {
  const callerUid = requireAuth(req);
  const role = (req.data?.role ?? 'student') as Role;
  if (!['student', 'teacher', 'admin'].includes(role)) {
    throw new HttpsError('invalid-argument', 'Invalid role.');
  }
  const name = asString(req.data?.name, 'name', 64);
  const password = asString(req.data?.password, 'password');
  if (password.length < 6) throw new HttpsError('invalid-argument', 'Password must have at least 6 characters.');
  const courseId: string | undefined = typeof req.data?.courseId === 'string' ? req.data.courseId : undefined;

  const callerRole = role === 'student' ? await requireCourseManager(callerUid, courseId) : await getRole(callerUid);
  if (role !== 'student' && callerRole !== 'admin') {
    throw new HttpsError('permission-denied', 'Only admins can create staff accounts.');
  }

  let email: string;
  let phone = '';
  if (role === 'student') {
    phone = normalizePhone(asString(req.data?.phone, 'phone', 32));
    if (!courseId) throw new HttpsError('invalid-argument', '"courseId" is required for students.');
    if (!(await db.doc(`courses/${courseId}`).get()).exists) {
      throw new HttpsError('invalid-argument', 'Unknown course.');
    }
    try {
      email = phoneToEmail(phone);
    } catch {
      throw new HttpsError('invalid-argument', 'Invalid phone number.');
    }
  } else {
    email = asString(req.data?.email, 'email', 254).toLowerCase();
    phone = typeof req.data?.phone === 'string' ? normalizePhone(req.data.phone).slice(0, 16) : '';
  }

  let user;
  try {
    user = await auth.createUser({ email, password, displayName: name });
  } catch (e: unknown) {
    const code = (e as { code?: string }).code;
    if (code === 'auth/email-already-exists') {
      throw new HttpsError('already-exists', role === 'student' ? 'Phone already registered.' : 'E-mail already registered.');
    }
    throw new HttpsError('internal', 'Could not create the account.');
  }

  await db.doc(`users/${user.uid}`).set({
    role,
    name,
    phone,
    email: role === 'student' ? '' : email,
    photo: asOptionalPhoto(req.data?.photo),
    status: 'active',
    courseId: courseId ?? '',
    createdAt: FieldValue.serverTimestamp(),
  });

  return { uid: user.uid };
});

export const resetUserPassword = onCall(async (req) => {
  const callerUid = requireAuth(req);
  const uid = asString(req.data?.uid, 'uid');
  const password = asString(req.data?.password, 'password');
  if (password.length < 6) throw new HttpsError('invalid-argument', 'Password must have at least 6 characters.');

  const target = await db.doc(`users/${uid}`).get();
  if (!target.exists) throw new HttpsError('not-found', 'User not found.');
  if (target.get('role') === 'student') {
    await requireCourseManager(callerUid, target.get('courseId'));
  } else if ((await getRole(callerUid)) !== 'admin') {
    throw new HttpsError('permission-denied', 'Not allowed.');
  }

  await auth.updateUser(uid, { password });
  await auth.revokeRefreshTokens(uid);
  return { ok: true };
});

export const deleteUser = onCall(async (req) => {
  const callerUid = requireAuth(req);
  if ((await getRole(callerUid)) !== 'admin') throw new HttpsError('permission-denied', 'Not allowed.');
  const uid = asString(req.data?.uid, 'uid');
  if (uid === callerUid) throw new HttpsError('failed-precondition', 'You cannot delete your own account.');

  await auth.deleteUser(uid).catch((e) => {
    if ((e as { code?: string }).code !== 'auth/user-not-found') throw e;
  });
  await db.doc(`users/${uid}`).delete();
  return { ok: true };
});

// ---------------------------------------------------------------------------
// triggers
// ---------------------------------------------------------------------------

/**
 * Exams drive the tests lifecycle:
 *  - open (pending/ongoing) exam  -> one test per student of the course (+ notification)
 *  - exam changed                 -> refresh the denormalised copy inside its tests
 *  - exam finished                -> still-open tests become 'missing' (score 0)
 *  - exam deleted                 -> its tests are deleted
 */
export const onExamWritten = onDocumentWritten('exams/{examId}', async (event) => {
  const examId = event.params.examId;
  const before = event.data?.before.data();
  const after = event.data?.after.data();

  if (!after) {
    const tests = await db.collection('tests').where('examId', '==', examId).get();
    for (const t of tests.docs) await db.recursiveDelete(t.ref);
    return;
  }

  if (OPEN_STATUSES.includes(after.status) && after.courseId) {
    const students = await db
      .collection('users')
      .where('role', '==', 'student')
      .where('courseId', '==', after.courseId)
      .get();
    const created = await provisionTests(
      examId,
      after,
      students.docs.filter((s) => s.get('status') === 'active').map((s) => s.id),
    );
    if (created) logger.info(`Exam ${examId}: provisioned ${created} tests`);
  }

  if (!before) return;

  const summaryChanged =
    JSON.stringify(examSummary(examId, before)) !== JSON.stringify(examSummary(examId, after)) ||
    before.excludeFromAverage !== after.excludeFromAverage;
  const nowFinished = after.status === 'finished' && before.status !== 'finished';
  if (!summaryChanged && !nowFinished) return;

  const tests = await db.collection('tests').where('examId', '==', examId).get();
  const summary = examSummary(examId, after);
  let batch = db.batch();
  let ops = 0;
  for (const t of tests.docs) {
    const patch: DocumentData = { exam: summary, excludeFromAverage: after.excludeFromAverage === true };
    if (nowFinished && OPEN_STATUSES.includes(t.get('status'))) {
      patch.status = 'missing';
      patch.score = 0;
    }
    batch.update(t.ref, patch);
    if (++ops === 450) {
      await batch.commit();
      batch = db.batch();
      ops = 0;
    }
  }
  if (ops) await batch.commit();
});

/** New student -> tests for every open exam of their course, and an empty stats doc. */
export const onUserCreated = onDocumentCreated('users/{uid}', async (event) => {
  const data = event.data?.data();
  if (!data || data.role !== 'student') return;
  const uid = event.params.uid;

  if (data.courseId && data.status === 'active') {
    const exams = await db
      .collection('exams')
      .where('courseId', '==', data.courseId)
      .where('status', 'in', [...OPEN_STATUSES])
      .get();
    for (const exam of exams.docs) {
      await provisionTests(exam.id, exam.data(), [uid]);
    }
  }
  await recomputeStats(uid);
});

function studentIdsOf(event: { data?: { before: { data(): DocumentData | undefined }; after: { data(): DocumentData | undefined } } }) {
  const ids = new Set<string>();
  const b = event.data?.before.data()?.studentId;
  const a = event.data?.after.data()?.studentId;
  if (typeof b === 'string' && b) ids.add(b);
  if (typeof a === 'string' && a) ids.add(a);
  return [...ids];
}

function statsRelevantChange(before: DocumentData | undefined, after: DocumentData | undefined, fields: string[]) {
  if (!before || !after) return true;
  return fields.some((f) => JSON.stringify(before[f]) !== JSON.stringify(after[f]));
}

export const onTestWritten = onDocumentWritten('tests/{testId}', async (event) => {
  const before = event.data?.before.data();
  const after = event.data?.after.data();
  if (!statsRelevantChange(before, after, ['status', 'score', 'studentId', 'excludeFromAverage'])) return;
  await Promise.all(studentIdsOf(event).map(recomputeStats));
});

export const onAttendanceWritten = onDocumentWritten('attendances/{id}', async (event) => {
  const before = event.data?.before.data();
  const after = event.data?.after.data();
  if (!statsRelevantChange(before, after, ['status', 'studentId'])) return;
  await Promise.all(studentIdsOf(event).map(recomputeStats));
});

export const onDailypointWritten = onDocumentWritten('dailypoints/{id}', async (event) => {
  const before = event.data?.before.data();
  const after = event.data?.after.data();
  if (!statsRelevantChange(before, after, ['point', 'studentId'])) return;
  await Promise.all(studentIdsOf(event).map(recomputeStats));
});

/** Public course catalogue for the sign-up form: only id, name and room (no teacher data). */
export const onCourseWritten = onDocumentWritten('courses/{courseId}', async (event) => {
  const ref = db.doc(`courseCatalog/${event.params.courseId}`);
  const after = event.data?.after.data();
  if (!after) {
    await ref.delete();
    return;
  }
  await ref.set({ name: after.name ?? '', room: after.room ?? '' });
});

/** Closes tests whose time ran out without a submission (every 5 minutes). */
export const closeExpiredTests = onSchedule('every 5 minutes', async () => {
  const ongoing = await db.collection('tests').where('status', '==', 'ongoing').get();
  const examTimes = new Map<string, unknown>();
  const now = Date.now();
  let closed = 0;
  for (const t of ongoing.docs) {
    const startedAt = t.get('startedAt') as Timestamp | null;
    if (!startedAt) continue;
    const examId: string = t.get('examId');
    if (!examTimes.has(examId)) examTimes.set(examId, (await db.doc(`exams/${examId}`).get()).get('time'));
    if (isExpired(startedAt.toMillis(), examTimes.get(examId), now)) {
      await t.ref.update({ status: 'missing', score: 0, finishedAt: FieldValue.serverTimestamp() });
      closed++;
    }
  }
  if (closed) logger.info(`Closed ${closed} expired tests`);
});
