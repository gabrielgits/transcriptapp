# Transcript — Firebase backend contract

The app no longer uses the Laravel API (`transcriptweb`). Everything runs on Firebase project
**`transcript-app-gv`** (Firestore + Functions in `europe-west1`).

| Piece | Where |
|---|---|
| Security rules | `firestore.rules`, `storage.rules` |
| Indexes | `firestore.indexes.json` |
| Cloud Functions | `functions/src/index.ts` (logic in `functions/src/scoring.ts`) |
| Seed / bootstrap | `functions/scripts/seed.ts`, `functions/scripts/make-admin.ts` |

## Authentication

Firebase Auth, e-mail + password provider.

- **Students** log in with **phone + password**. The phone is mapped to a synthetic e-mail:
  `digitsOnly(phone) + "@phone.transcript.ao"` (e.g. `+244 923 000 001` → `244923000001@phone.transcript.ao`).
  Must stay identical to `phoneToEmail()` in `functions/src/scoring.ts`. Valid: 6–16 digits.
- **Teachers / admins** log in with a real e-mail + password.
- The login field accepts either: contains `@` → e-mail, otherwise → phone.
- Role is `users/{uid}.role` (`student` | `teacher` | `admin`). No custom claims.
  Accounts with `status != 'active'` lose all role permissions (rules and functions).
- Password reset for students: staff call `resetUserPassword` (no e-mail flow — synthetic addresses).

### Self sign-up (students)
1. `createUserWithEmailAndPassword(phoneToEmail(phone), password)`
2. `users/{uid}.set({role:'student', name, phone, photo, status:'active', courseId, createdAt: serverTimestamp})`
   — exactly these keys; rules reject anything else. `phone` = digits only and must match the login e-mail;
   `photo` = `''` or a `https://firebasestorage.googleapis.com/...` URL.
   The course picker reads the public `courseCatalog` collection (`courses` itself requires auth).
3. Trigger `onUserCreated` creates the student's tests for open exams and their `stats` doc.

## Collections

All IDs are **strings**. Timestamps are Firestore `Timestamp`.

```
users/{uid}         role, name, phone, email, photo, status('active'|'inactive'), courseId, createdAt
courses/{id}        name, room, teacherId, teacherName, teacherEmail     (admin, its teacher, its students)
courseCatalog/{id}  name, room                                          (public, written by onCourseWritten)
classes/{id}        summary, courseId, date
exams/{id}          name(1–128), status('pending'|'ongoing'|'finished'), time(int min, 1–600), excludeFromAverage(bool),
                    courseId, classeId, classe{id,summary,courseId}, createdAt
exams/{id}/questions/{qid}
                    question, order, answers[{id,line,answer}], correctAnswerId, correctLine   (staff only)
tests/{examId_studentId}
                    status('pending'|'ongoing'|'finished'|'missing'), score(0–20), points, examId, courseId,
                    exam{id,name,status,time,courseId,classeId,classe,createdAt}, excludeFromAverage,
                    studentId, startedAt, finishedAt, correctCount, questionCount, createdAt      (functions only)
tests/{id}/answers/{qid}
                    id, studentId, testeId, answerId, correct,
                    question{id,question,examId,answers[],correctAnswerId,correctLine},
                    answer{id,line,answer,questionId}       (owner can read only once the EXAM is 'finished')
attendances/{id}    status('pending'|'present'|'absent'), studentId, courseId, classeId, classe{...}, createdAt
dailypoints/{id}    point(int 0–20), studentId, courseId, classeId, classe{...}, createdAt
notifications/{id}  studentId, courseId, title, text, state('new'|'read'), type, date
stats/{studentId}   testesAverage, attendancesPercent, dailypointsAverageFinal, finalAverage,
                    attendancesCountAll, attendancesCountPresent, attendancesCountAbsent,
                    dailypointsCountAll, dailypointsAverage, testesReportAverage, studentId, courseId, updatedAt
                    (functions only)
```

Staff writing `attendances`/`dailypoints`/`exams`/`classes` must include `courseId` and the denormalised `classe` map.
For `attendances`, `dailypoints` and `notifications` the `studentId` must belong to that `courseId` and cannot change.
Students can read `courses`/`classes`/`exams` of their own course only. Teachers read only students, stats and
notifications of courses they teach.

### Exam lifecycle
`pending` (published: tests exist and are listed, cannot be started) → `ongoing` (open: students can start) →
`finished` (closed: unsubmitted tests become `missing`, corrections become visible to students).
Recommended IDs: attendance/dailypoint `{classeId}_{studentId}` (one per student per lesson).

## Cloud Functions (callable, region `europe-west1`)

| Name | Caller | Input | Output |
|---|---|---|---|
| `startTest` | student (owner) | `{testId}` | `[{id, question, examId, order, answers:[{id,line,answer,questionId}]}]` — no answer key. Exam must be `ongoing`. Marks test `ongoing` and sets `startedAt` (once). Errors: `not-found`, `failed-precondition` ("The test is not available" / "The exam is not available"), `deadline-exceeded` (time over → test `missing`) |
| `submitTest` | student (owner) | `{testId, selectedAnswers: {questionId: answerId}}` (≤500) | the closed test (`status:'finished'`, `score`, `correctCount`, `questionCount`, `expired:false`, `exam`, ISO date strings). Score = correct/total×20. Test must be started; if `startedAt + exam.time min + 1 min` has passed → `status:'missing'`, `score:0`, `expired:true` |
| `createUser` | admin (any role) / teacher (students of own course) | `{role, name, password, phone?, email?, courseId?, photo?}` | `{uid}` |
| `resetUserPassword` | admin / teacher of student's course | `{uid, password}` | `{ok}` |
| `deleteUser` | admin | `{uid}` | `{ok}` |

## Triggers

- `onExamWritten` — exam open (`pending`/`ongoing`) → one test per active student of the course + a notification;
  exam edited → refresh `exam` copy in its tests; exam → `finished` → open tests become `missing` (score 0);
  exam deleted → its tests deleted.
- `onUserCreated` — new student → tests for open exams + initial stats.
- `onTestWritten`, `onAttendanceWritten`, `onDailypointWritten` → recompute `stats/{studentId}`.
- `onCourseWritten` → mirror `{name, room}` into `courseCatalog`.
- `closeExpiredTests` (every 5 min) → `ongoing` tests past their time become `missing`.

### Final score (port of Laravel `finalScore`)
- `testesAverage` = mean score of closed tests (`finished`/`missing`) excluding `excludeFromAverage`.
- `attendancesPercent` = present / all × 100.
- daily-point bonus: <50% → −2; 50–70% → 0; 70–90% → mean×0.5; ≥90% → mean.
- `finalAverage` = testesAverage + bonus (not clamped — can exceed 20, as in Laravel).

## Local development

```bash
# JDK 25+ is required by the emulators
firebase emulators:start --only auth,firestore,functions,storage
npm --prefix functions run seed      # sample data, password: transcript123
flutter run --dart-define=USE_EMULATORS=true
```

Seed accounts: `admin@transcript.ao`, `professor@transcript.ao`, students `923000001`–`923000003`.

## Tests

```bash
npm --prefix functions test          # grading + stats unit tests
npm --prefix functions run test:rules  # security rules (starts the Firestore emulator)
```
