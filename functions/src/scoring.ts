/**
 * Pure grading and statistics logic, ported from the former Laravel backend
 * (StudentsAnswerController::store, StudentController::finalScore,
 * AttendanceController::student, DailypointController::student,
 * TestController::studentLimit). Kept free of Firebase so it is unit-testable.
 */

export type TestStatus = 'pending' | 'ongoing' | 'finished' | 'missing';

/** Statuses in which a student may still start or submit a test. */
export const OPEN_STATUSES: ReadonlyArray<string> = ['pending', 'ongoing'];

export interface AnswerKey {
  /** questionId -> id of the correct answer option */
  [questionId: string]: string;
}

export interface GradeResult {
  correct: number;
  total: number;
  /** Score on the 0–20 scale. */
  score: number;
}

/**
 * Grades a submission. Score = correct / totalQuestions * 20 (as in Laravel).
 * Answers to questions that are not part of the exam are ignored.
 */
export function gradeTest(key: AnswerKey, selected: Record<string, string>): GradeResult {
  const total = Object.keys(key).length;
  if (total === 0) {
    return { correct: 0, total: 0, score: 0 };
  }
  let correct = 0;
  for (const [questionId, answerId] of Object.entries(selected)) {
    if (Object.hasOwn(key, questionId) && key[questionId] === answerId) {
      correct++;
    }
  }
  return { correct, total, score: (correct / total) * 20 };
}

export interface TestRow {
  status: string;
  score: number;
  /** When true the test is left out of the final average (was a hardcoded exam_id list in Laravel). */
  excludeFromAverage?: boolean;
}

export interface AttendanceRow {
  status: string;
}

export interface DailypointRow {
  point: number;
}

export interface StudentStats {
  // final score (StudentScoreModel)
  testesAverage: number;
  attendancesPercent: number;
  dailypointsAverageFinal: number;
  finalAverage: number;
  // attendance report (AttendanceReportModel)
  attendancesCountAll: number;
  attendancesCountPresent: number;
  attendancesCountAbsent: number;
  // daily points report (DailypointReportModel)
  dailypointsCountAll: number;
  dailypointsAverage: number;
  // tests report (TesteReportModel.average) — all closed tests, no exclusions
  testesReportAverage: number;
}

function average(values: number[]): number | null {
  if (values.length === 0) return null;
  return values.reduce((a, b) => a + b, 0) / values.length;
}

const isClosed = (t: TestRow) => !OPEN_STATUSES.includes(t.status);

/**
 * Daily-point bonus as a function of attendance, reproducing Laravel exactly:
 *  - attendance < 50%        -> -2
 *  - 50% <= attendance < 70% -> 0
 *  - 70% <= attendance < 90% -> average * 0.5
 *  - attendance >= 90%       -> average
 * (A student with no attendance records has 0% and therefore gets -2, as before.)
 */
export function dailypointsBonus(attendancesPercent: number, dailypointsAverage: number | null): number {
  if (attendancesPercent < 50) return -2;
  const avg = dailypointsAverage ?? 0;
  if (attendancesPercent >= 70 && attendancesPercent < 90) return avg * 0.5;
  if (attendancesPercent >= 90) return avg;
  return 0;
}

export function computeStats(
  tests: TestRow[],
  attendances: AttendanceRow[],
  dailypoints: DailypointRow[],
): StudentStats {
  const closed = tests.filter(isClosed);
  const testesAverage = average(closed.filter((t) => !t.excludeFromAverage).map((t) => t.score)) ?? 0;
  const testesReportAverage = average(closed.map((t) => t.score)) ?? 0;

  const attendancesCountAll = attendances.length;
  const attendancesCountPresent = attendances.filter((a) => a.status === 'present').length;
  const attendancesCountAbsent = attendancesCountAll - attendancesCountPresent;
  const attendancesPercent = attendancesCountAll > 0 ? (attendancesCountPresent / attendancesCountAll) * 100 : 0;

  const dpAverage = average(dailypoints.map((d) => d.point));
  const dailypointsAverageFinal = dailypointsBonus(attendancesPercent, dpAverage);

  const finalAverage = testesAverage + dailypointsAverageFinal;

  return {
    testesAverage,
    attendancesPercent,
    dailypointsAverageFinal: Number.isFinite(dailypointsAverageFinal) ? dailypointsAverageFinal : 0,
    finalAverage: Number.isFinite(finalAverage) ? finalAverage : 0,
    attendancesCountAll,
    attendancesCountPresent,
    attendancesCountAbsent,
    dailypointsCountAll: dailypoints.length,
    dailypointsAverage: dpAverage ?? 0,
    testesReportAverage,
  };
}

/** Grace period added to the exam duration before a started test expires. */
export const GRACE_MS = 60_000;

/** True when a test started at [startedAtMs] is past the exam duration ([minutes], default 30) plus grace. */
export function isExpired(startedAtMs: number, minutes: unknown, nowMs: number): boolean {
  const m = typeof minutes === 'number' && minutes > 0 ? minutes : 30;
  return nowMs > startedAtMs + m * 60_000 + GRACE_MS;
}

/** Synthetic Firebase Auth e-mail for phone + password login. Must match the Flutter app. */
export const PHONE_EMAIL_DOMAIN = 'phone.transcript.ao';

export function normalizePhone(phone: string): string {
  return phone.replace(/\D/g, '');
}

export function phoneToEmail(phone: string): string {
  const digits = normalizePhone(phone);
  if (digits.length < 6 || digits.length > 16) {
    throw new Error('Invalid phone number');
  }
  return `${digits}@${PHONE_EMAIL_DOMAIN}`;
}
