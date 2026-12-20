/**
 * Seeds example data (1 admin, 1 teacher, 1 course, 3 students, 2 classes, 1 exam with 5 questions).
 *
 * Emulators (default):  npm run seed
 * Production:           SEED_PROD=1 GOOGLE_APPLICATION_CREDENTIALS=key.json npm run seed
 *
 * With the Functions emulator running, the triggers create tests and stats automatically.
 */
import { initializeApp } from 'firebase-admin/app';
import { getAuth } from 'firebase-admin/auth';
import { FieldValue, getFirestore } from 'firebase-admin/firestore';
import { phoneToEmail } from '../src/scoring';

if (!process.env.SEED_PROD) {
  process.env.FIRESTORE_EMULATOR_HOST ??= '127.0.0.1:8080';
  process.env.FIREBASE_AUTH_EMULATOR_HOST ??= '127.0.0.1:9099';
}

initializeApp({ projectId: process.env.GCLOUD_PROJECT ?? 'transcript-app-gv' });
const db = getFirestore();
const auth = getAuth();
const PASSWORD = process.env.SEED_PASSWORD ?? 'transcript123';

async function upsertUser(uid: string, email: string, name: string) {
  try {
    await auth.getUser(uid);
  } catch {
    await auth.createUser({ uid, email, password: PASSWORD, displayName: name });
  }
}

async function main() {
  await upsertUser('seed-admin', 'admin@transcript.ao', 'Administrador');
  await db.doc('users/seed-admin').set({
    role: 'admin', name: 'Administrador', email: 'admin@transcript.ao', phone: '', photo: '',
    status: 'active', courseId: '', createdAt: FieldValue.serverTimestamp(),
  });

  await upsertUser('seed-teacher', 'professor@transcript.ao', 'Ana Ferreira');
  await db.doc('users/seed-teacher').set({
    role: 'teacher', name: 'Ana Ferreira', email: 'professor@transcript.ao', phone: '', photo: '',
    status: 'active', courseId: '', createdAt: FieldValue.serverTimestamp(),
  });

  await db.doc('courses/seed-course').set({
    name: 'Programação I', room: 'B12',
    teacherId: 'seed-teacher', teacherName: 'Ana Ferreira', teacherEmail: 'professor@transcript.ao',
  });

  const students = [
    ['seed-student-1', 'João Silva', '923000001'],
    ['seed-student-2', 'Maria Costa', '923000002'],
    ['seed-student-3', 'Pedro Santos', '923000003'],
  ];
  for (const [uid, name, phone] of students) {
    await upsertUser(uid, phoneToEmail(phone), name);
    await db.doc(`users/${uid}`).set({
      role: 'student', name, phone, photo: '', status: 'active',
      courseId: 'seed-course', createdAt: FieldValue.serverTimestamp(),
    });
  }

  const classe1 = { id: 'seed-class-1', summary: 'Introdução a algoritmos', courseId: 'seed-course' };
  const classe2 = { id: 'seed-class-2', summary: 'Variáveis e tipos', courseId: 'seed-course' };
  for (const c of [classe1, classe2]) {
    await db.doc(`classes/${c.id}`).set({ summary: c.summary, courseId: c.courseId, date: FieldValue.serverTimestamp() });
  }

  const questions = [
    ['Qual destes é um tipo inteiro em Dart?', ['int', 'String', 'bool', 'List'], 0],
    ['Que palavra-chave declara uma constante em tempo de compilação?', ['var', 'final', 'const', 'late'], 2],
    ['Qual é o resultado de 7 ~/ 2 em Dart?', ['3.5', '3', '4', '1'], 1],
    ['Que estrutura repete código enquanto uma condição é verdadeira?', ['if', 'switch', 'while', 'try'], 2],
    ['Qual destes NÃO é um operador lógico?', ['&&', '||', '!', '%'], 3],
  ] as const;

  const examRef = db.doc('exams/seed-exam');
  for (const [i, [question, options, correct]] of questions.entries()) {
    const lines = ['A', 'B', 'C', 'D'];
    await examRef.collection('questions').doc(`q${i + 1}`).set({
      question,
      order: i + 1,
      answers: options.map((answer, j) => ({ id: `q${i + 1}a${j + 1}`, line: lines[j], answer })),
      correctAnswerId: `q${i + 1}a${correct + 1}`,
      correctLine: lines[correct],
    });
  }
  // Written last: an open exam triggers test provisioning for the course's students.
  await examRef.set({
    name: 'Teste 1 — Fundamentos', status: 'ongoing', time: 30, excludeFromAverage: false,
    courseId: 'seed-course', classeId: classe1.id, classe: classe1, createdAt: FieldValue.serverTimestamp(),
  });

  for (const [uid] of students) {
    for (const [c, status, point] of [[classe1, 'present', 2], [classe2, uid === 'seed-student-3' ? 'absent' : 'present', 3]] as const) {
      await db.doc(`attendances/${c.id}_${uid}`).set({
        status, studentId: uid, courseId: 'seed-course', classeId: c.id, classe: c, createdAt: FieldValue.serverTimestamp(),
      });
      await db.doc(`dailypoints/${c.id}_${uid}`).set({
        point, studentId: uid, courseId: 'seed-course', classeId: c.id, classe: c, createdAt: FieldValue.serverTimestamp(),
      });
    }
  }

  console.log(`Seed done. Password for every account: ${PASSWORD}`);
  console.log('Admin: admin@transcript.ao | Teacher: professor@transcript.ao | Students: 923000001..3');
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
