import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
  RulesTestEnvironment,
} from '@firebase/rules-unit-testing';
import { collection, doc, getDoc, getDocs, query, serverTimestamp, setDoc, updateDoc, where } from 'firebase/firestore';
import { afterAll, beforeAll, beforeEach, describe, it } from 'vitest';

let env: RulesTestEnvironment;

beforeAll(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-transcript',
    firestore: { rules: readFileSync(resolve(__dirname, '../../firestore.rules'), 'utf8') },
  });
});

afterAll(async () => env.cleanup());

beforeEach(async () => {
  await env.clearFirestore();
  await env.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await setDoc(doc(db, 'users/admin'), { role: 'admin', name: 'Admin', status: 'active' });
    await setDoc(doc(db, 'users/teacher'), { role: 'teacher', name: 'T', status: 'active' });
    await setDoc(doc(db, 'users/other-teacher'), { role: 'teacher', name: 'T2', status: 'active' });
    await setDoc(doc(db, 'users/alice'), { role: 'student', name: 'Alice', courseId: 'c1', status: 'active', phone: '1', photo: '' });
    await setDoc(doc(db, 'users/bob'), { role: 'student', name: 'Bob', courseId: 'c1', status: 'active', phone: '2' });
    await setDoc(doc(db, 'users/eve'), { role: 'student', name: 'Eve', courseId: 'c2', status: 'active', phone: '5' });
    await setDoc(doc(db, 'users/fired-teacher'), { role: 'teacher', name: 'F', status: 'inactive' });
    await setDoc(doc(db, 'courses/c1'), { name: 'Math', room: 'A1', teacherId: 'teacher' });
    await setDoc(doc(db, 'courses/c2'), { name: 'Bio', room: 'B1', teacherId: 'other-teacher' });
    await setDoc(doc(db, 'courseCatalog/c1'), { name: 'Math', room: 'A1' });
    await setDoc(doc(db, 'exams/e1'), { name: 'Exam', status: 'ongoing', time: 30, courseId: 'c1' });
    await setDoc(doc(db, 'exams/e1/questions/q1'), { question: '?', correctAnswerId: 'a1', answers: [] });
    await setDoc(doc(db, 'tests/e1_alice'), { studentId: 'alice', courseId: 'c1', examId: 'e1', status: 'finished', score: 10 });
    await setDoc(doc(db, 'tests/e1_alice/answers/q1'), { answerId: 'a1' });
    await setDoc(doc(db, 'tests/e1_bob'), { studentId: 'bob', courseId: 'c1', examId: 'e1', status: 'pending', score: 0 });
    await setDoc(doc(db, 'attendances/at1'), { studentId: 'alice', courseId: 'c1', status: 'present' });
    await setDoc(doc(db, 'stats/alice'), { finalAverage: 10 });
    await setDoc(doc(db, 'stats/alice'), { finalAverage: 10, courseId: 'c1' });
    await setDoc(doc(db, 'notifications/n1'), { studentId: 'alice', courseId: 'c1', state: 'new', title: 't' });
  });
});

const as = (uid: string, claims: Record<string, unknown> = {}) => env.authenticatedContext(uid, claims).firestore();

async function finishExam() {
  await env.withSecurityRulesDisabled(async (ctx) => {
    await updateDoc(doc(ctx.firestore(), 'exams/e1'), { status: 'finished' });
  });
}

describe('students', () => {
  it('cannot read the answer key', async () => {
    await assertFails(getDoc(doc(as('alice'), 'exams/e1/questions/q1')));
  });

  it('read only their own tests', async () => {
    await assertSucceeds(getDoc(doc(as('alice'), 'tests/e1_alice')));
    await assertFails(getDoc(doc(as('alice'), 'tests/e1_bob')));
    await assertSucceeds(getDocs(query(collection(as('alice'), 'tests'), where('studentId', '==', 'alice'))));
    await assertFails(getDocs(collection(as('alice'), 'tests')));
  });

  it('cannot write scores', async () => {
    await assertFails(updateDoc(doc(as('bob'), 'tests/e1_bob'), { score: 20 }));
    await assertFails(setDoc(doc(as('bob'), 'tests/e1_bob/answers/q1'), { answerId: 'a1' }));
    await assertFails(setDoc(doc(as('bob'), 'stats/bob'), { finalAverage: 20 }));
  });

  it('see the correction only once the whole exam is finished', async () => {
    await assertFails(getDoc(doc(as('alice'), 'tests/e1_alice/answers/q1'))); // exam still ongoing
    await finishExam();
    await assertSucceeds(getDoc(doc(as('alice'), 'tests/e1_alice/answers/q1')));
    await assertFails(getDoc(doc(as('bob'), 'tests/e1_alice/answers/q1')));
  });

  it('read exams of their own course only', async () => {
    await assertSucceeds(getDoc(doc(as('alice'), 'exams/e1')));
    await assertFails(getDoc(doc(as('eve'), 'exams/e1')));
    await assertFails(getDoc(doc(as('eve'), 'courses/c1')));
  });

  it('cannot promote themselves', async () => {
    await assertFails(updateDoc(doc(as('alice'), 'users/alice'), { role: 'admin' }));
    await assertFails(updateDoc(doc(as('alice'), 'users/alice'), { courseId: 'c2' }));
    await assertSucceeds(updateDoc(doc(as('alice'), 'users/alice'), { name: 'Alice B.' }));
  });

  it('can self-register only as student, with the phone behind their login', async () => {
    const carl = () => as('carl', { email: '923111222@phone.transcript.ao' });
    const base = { name: 'Carl', phone: '923111222', photo: '', status: 'active', courseId: 'c1', createdAt: serverTimestamp() };
    await assertFails(setDoc(doc(carl(), 'users/carl'), { ...base, role: 'admin' }));
    await assertFails(setDoc(doc(carl(), 'users/dave'), { ...base, role: 'student' }));
    await assertFails(setDoc(doc(carl(), 'users/carl'), { ...base, role: 'student', phone: '923000001' }));
    await assertFails(setDoc(doc(carl(), 'users/carl'), { ...base, role: 'student', photo: 'javascript:alert(1)' }));
    await assertSucceeds(setDoc(doc(carl(), 'users/carl'), { ...base, role: 'student' }));
  });

  it('read own stats and attendances only', async () => {
    await assertSucceeds(getDoc(doc(as('alice'), 'stats/alice')));
    await assertFails(getDoc(doc(as('bob'), 'stats/alice')));
    await assertFails(getDoc(doc(as('bob'), 'attendances/at1')));
  });

  it('can only mark notifications as read', async () => {
    await assertSucceeds(updateDoc(doc(as('alice'), 'notifications/n1'), { state: 'read' }));
    await assertFails(updateDoc(doc(as('alice'), 'notifications/n1'), { title: 'x' }));
    await assertFails(updateDoc(doc(as('bob'), 'notifications/n1'), { state: 'read' }));
  });
});

describe('teachers', () => {
  it('manage their own course', async () => {
    await assertSucceeds(getDoc(doc(as('teacher'), 'exams/e1/questions/q1')));
    await assertSucceeds(
      setDoc(doc(as('teacher'), 'attendances/at2'), { studentId: 'bob', courseId: 'c1', classeId: 'x', status: 'absent' }),
    );
    await assertSucceeds(setDoc(doc(as('teacher'), 'dailypoints/d1'), { studentId: 'bob', courseId: 'c1', classeId: 'x', point: 2 }));
    await assertSucceeds(getDocs(query(collection(as('teacher'), 'users'), where('courseId', '==', 'c1'), where('role', '==', 'student'))));
    await assertSucceeds(getDoc(doc(as('teacher'), 'stats/alice')));
  });

  it('cannot grade students of other courses or out of range', async () => {
    await assertFails(setDoc(doc(as('teacher'), 'dailypoints/d2'), { studentId: 'eve', courseId: 'c1', classeId: 'x', point: 2 }));
    await assertFails(setDoc(doc(as('teacher'), 'dailypoints/d3'), { studentId: 'bob', courseId: 'c1', classeId: 'x', point: 999 }));
    await assertFails(updateDoc(doc(as('teacher'), 'attendances/at1'), { studentId: 'bob' }));
    await assertFails(setDoc(doc(as('teacher'), 'notifications/n2'), { studentId: 'eve', courseId: 'c1', state: 'new', title: 'x' }));
  });

  it('cannot read people or stats outside their courses', async () => {
    await assertFails(getDoc(doc(as('teacher'), 'users/eve')));
    await assertFails(getDoc(doc(as('teacher'), 'users/admin')));
    await assertFails(getDoc(doc(as('other-teacher'), 'stats/alice')));
    await assertFails(getDoc(doc(as('other-teacher'), 'notifications/n1')));
  });

  it('lose access when deactivated', async () => {
    await env.withSecurityRulesDisabled(async (ctx) => {
      await updateDoc(doc(ctx.firestore(), 'courses/c1'), { teacherId: 'fired-teacher' });
    });
    await assertFails(getDoc(doc(as('fired-teacher'), 'exams/e1/questions/q1')));
  });

  it('cannot touch other courses or create courses', async () => {
    await assertFails(getDoc(doc(as('other-teacher'), 'exams/e1/questions/q1')));
    await assertFails(
      setDoc(doc(as('other-teacher'), 'attendances/at3'), { studentId: 'bob', courseId: 'c1', classeId: 'x', status: 'absent' }),
    );
    await assertFails(setDoc(doc(as('teacher'), 'courses/c2'), { name: 'X', room: 'B', teacherId: 'teacher' }));
  });
});

describe('anonymous', () => {
  it('can list the course catalogue (sign-up) but nothing else', async () => {
    const anon = env.unauthenticatedContext().firestore();
    await assertSucceeds(getDocs(collection(anon, 'courseCatalog')));
    await assertFails(getDocs(collection(anon, 'courses')));
    await assertFails(getDoc(doc(anon, 'exams/e1')));
    await assertFails(getDoc(doc(anon, 'users/alice')));
  });
});

describe('admins', () => {
  it('can create courses', async () => {
    await assertSucceeds(setDoc(doc(as('admin'), 'courses/c2'), { name: 'X', room: 'B', teacherId: 'teacher' }));
  });
});
