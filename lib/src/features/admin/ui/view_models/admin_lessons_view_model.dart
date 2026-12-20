import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/admin_lessons_repository.dart';
import '../../data/repositories/admin_users_repository.dart';
import '../../domain/models/admin_views_models.dart';
import '../../domain/models/lesson_model.dart';
import 'admin_accounts_view_model.dart';
import 'admin_dashboard_view_model.dart';
import 'admin_result.dart';

part 'admin_lessons_view_model.g.dart';

@riverpod
Future<List<LessonModel>> courseLessons(Ref ref, String courseId) async =>
    unwrap(await getIt<AdminLessonsRepository>().getLessons(courseId));

/// A lesson with the students who can be marked and the saved records.
/// Inactive students are only listed when they already have a record.
@riverpod
Future<LessonRosterModel> lessonRoster(Ref ref, String lessonId) async {
  final lessons = getIt<AdminLessonsRepository>();
  final lesson = unwrap(await lessons.getLesson(lessonId));
  final (students, attendances, dailypoints) = await (
    getIt<AdminUsersRepository>().getStudents(lesson.courseId),
    lessons.getAttendances(lesson),
    lessons.getDailypoints(lesson),
  ).wait;
  final attendanceMap = {for (final a in unwrap(attendances)) a.studentId: a.status};
  final pointMap = {for (final d in unwrap(dailypoints)) d.studentId: d.point};
  return LessonRosterModel(
    lesson: lesson,
    students: [
      for (final s in unwrap(students))
        if (s.isActive || attendanceMap.containsKey(s.id) || pointMap.containsKey(s.id)) s,
    ],
    attendances: attendanceMap,
    dailypoints: pointMap,
  );
}

/// Editable attendance sheet of a lesson: studentId -> 'present' | 'absent'.
/// Students without a saved record default to present.
@riverpod
class AttendanceSheet extends _$AttendanceSheet {
  @override
  Future<Map<String, String>> build(String lessonId) async {
    final roster = await ref.watch(lessonRosterProvider(lessonId).future);
    return initialSheet(roster);
  }

  static Map<String, String> initialSheet(LessonRosterModel roster) => {
        for (final s in roster.students)
          s.id: switch (roster.attendances[s.id]) {
            'absent' => 'absent',
            _ => 'present',
          },
      };

  void setStatus(String studentId, String status) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData({...current, studentId: status});
  }

  void markAll(String status) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData({for (final id in current.keys) id: status});
  }

  Future<Result<void>> save() async {
    final sheet = state.valueOrNull;
    final roster = ref.read(lessonRosterProvider(lessonId)).valueOrNull;
    if (sheet == null || roster == null) return const Result.ok(null);
    final result = await getIt<AdminLessonsRepository>().saveAttendances(roster.lesson, sheet);
    if (result is Ok) _invalidate(ref, roster.lesson);
    return result;
  }
}

/// Editable daily points of a lesson: studentId -> point (0–20) or `null` (not graded).
@riverpod
class DailypointSheet extends _$DailypointSheet {
  @override
  Future<Map<String, int?>> build(String lessonId) async {
    final roster = await ref.watch(lessonRosterProvider(lessonId).future);
    return {for (final s in roster.students) s.id: roster.dailypoints[s.id]};
  }

  void setPoint(String studentId, int? point) {
    final current = state.valueOrNull;
    if (current == null) return;
    if (point != null && (point < 0 || point > 20)) return;
    state = AsyncData({...current, studentId: point});
  }

  /// Saves the graded students; ungraded ones are left untouched.
  Future<Result<void>> save() async {
    final sheet = state.valueOrNull;
    final roster = ref.read(lessonRosterProvider(lessonId)).valueOrNull;
    if (sheet == null || roster == null) return const Result.ok(null);
    final points = {
      for (final e in sheet.entries)
        if (e.value != null) e.key: e.value!,
    };
    final result = await getIt<AdminLessonsRepository>().saveDailypoints(roster.lesson, points);
    if (result is Ok) _invalidate(ref, roster.lesson);
    return result;
  }
}

void _invalidate(Ref ref, LessonModel lesson) {
  ref.invalidate(lessonRosterProvider(lesson.id));
  ref.invalidate(courseStatsProvider(lesson.courseId));
  ref.invalidate(studentDetailProvider);
  ref.invalidate(adminDashboardProvider);
}

@Riverpod(keepAlive: true)
class LessonsController extends _$LessonsController {
  AdminLessonsRepository get _repository => getIt<AdminLessonsRepository>();

  @override
  FutureOr<void> build() {}

  Future<Result<T>> _run<T>(String courseId, Future<Result<T>> Function() action) async {
    state = const AsyncLoading();
    final result = await action();
    state = const AsyncData(null);
    if (result is Ok) {
      ref.invalidate(courseLessonsProvider(courseId));
      ref.invalidate(lessonRosterProvider);
    }
    return result;
  }

  Future<Result<String>> create({required String courseId, required String summary, required DateTime date}) =>
      _run(courseId, () => _repository.createLesson(courseId: courseId, summary: summary, date: date));

  Future<Result<void>> edit(LessonModel lesson, {required String summary, required DateTime date}) =>
      _run(lesson.courseId, () => _repository.updateLesson(id: lesson.id, summary: summary, date: date));

  Future<Result<void>> delete(LessonModel lesson) => _run(lesson.courseId, () async {
        final result = await _repository.deleteLesson(lesson);
        if (result is Ok) {
          ref.invalidate(courseStatsProvider(lesson.courseId));
          ref.invalidate(adminDashboardProvider);
        }
        return result;
      });
}
