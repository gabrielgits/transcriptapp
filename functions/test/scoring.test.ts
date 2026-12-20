import { describe, expect, it } from 'vitest';
import { computeStats, dailypointsBonus, gradeTest, isExpired, phoneToEmail } from '../src/scoring';

describe('gradeTest', () => {
  const key = { q1: 'a1', q2: 'b2', q3: 'c1', q4: 'd3' };

  it('scores correct / total * 20', () => {
    expect(gradeTest(key, { q1: 'a1', q2: 'b2', q3: 'x', q4: 'y' })).toEqual({ correct: 2, total: 4, score: 10 });
  });

  it('counts unanswered questions as wrong', () => {
    expect(gradeTest(key, { q1: 'a1' }).score).toBe(5);
  });

  it('ignores answers to questions outside the exam', () => {
    expect(gradeTest(key, { q1: 'a1', zz: 'a1' }).correct).toBe(1);
  });

  it('returns 0 for an exam without questions', () => {
    expect(gradeTest({}, { q1: 'a1' }).score).toBe(0);
  });
});

describe('dailypointsBonus (Laravel finalScore rules)', () => {
  it.each([
    [0, 18, -2],
    [49.9, 18, -2],
    [50, 18, 0],
    [69.9, 18, 0],
    [70, 18, 9],
    [89.9, 18, 9],
    [90, 18, 18],
    [100, 18, 18],
    [95, null, 0],
  ])('attendance %s%% with average %s -> %s', (pct, avg, expected) => {
    expect(dailypointsBonus(pct, avg as number | null)).toBe(expected);
  });
});

describe('computeStats', () => {
  it('reproduces finalScore', () => {
    const stats = computeStats(
      [
        { status: 'finished', score: 12 },
        { status: 'missing', score: 0 },
        { status: 'finished', score: 18 },
        { status: 'pending', score: 0 },
        { status: 'ongoing', score: 0 },
        { status: 'finished', score: 20, excludeFromAverage: true },
      ],
      [{ status: 'present' }, { status: 'present' }, { status: 'present' }, { status: 'absent' }],
      [{ point: 2 }, { point: 4 }],
    );
    expect(stats.testesAverage).toBe(10); // (12 + 0 + 18) / 3
    expect(stats.testesReportAverage).toBe(12.5); // includes excluded exam
    expect(stats.attendancesPercent).toBe(75);
    expect(stats.attendancesCountAbsent).toBe(1);
    expect(stats.dailypointsAverage).toBe(3);
    expect(stats.dailypointsAverageFinal).toBe(1.5);
    expect(stats.finalAverage).toBe(11.5);
  });

  it('gives -2 to a student with no records at all (Laravel behaviour)', () => {
    const stats = computeStats([], [], []);
    expect(stats.testesAverage).toBe(0);
    expect(stats.attendancesPercent).toBe(0);
    expect(stats.dailypointsAverageFinal).toBe(-2);
    expect(stats.finalAverage).toBe(-2);
  });
});

describe('phoneToEmail', () => {
  it('normalises the phone number', () => {
    expect(phoneToEmail('+244 943-962-996')).toBe('244943962996@phone.transcript.ao');
  });
  it('rejects invalid numbers', () => {
    expect(() => phoneToEmail('12')).toThrow();
  });
});

describe('isExpired', () => {
  const start = 1_000_000;
  it('allows the exam duration plus one minute of grace', () => {
    expect(isExpired(start, 30, start + 31 * 60_000)).toBe(false);
    expect(isExpired(start, 30, start + 31 * 60_000 + 1)).toBe(true);
  });
  it('defaults to 30 minutes for invalid durations', () => {
    expect(isExpired(start, undefined, start + 32 * 60_000)).toBe(true);
    expect(isExpired(start, -5, start + 20 * 60_000)).toBe(false);
  });
});

describe('gradeTest hardening', () => {
  it('does not match inherited object keys', () => {
    expect(gradeTest({ q1: 'a' }, { constructor: 'x', toString: 'y' } as Record<string, string>).correct).toBe(0);
  });
});
