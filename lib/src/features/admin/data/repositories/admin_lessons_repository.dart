import 'package:transcriptapp/src/features/attendances/domain/models/attendance_model.dart';
import 'package:transcriptapp/src/features/dailypoints/domain/models/dailypoint_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/lesson_model.dart';

abstract class AdminLessonsRepository {
  /// Lessons of a course, newest first.
  Future<Result<List<LessonModel>>> getLessons(String courseId);

  Future<Result<LessonModel>> getLesson(String id);

  Future<Result<String>> createLesson({
    required String courseId,
    required String summary,
    required DateTime date,
  });

  Future<Result<void>> updateLesson({
    required String id,
    required String summary,
    required DateTime date,
  });

  /// Deletes the lesson with its attendances and daily points.
  Future<Result<void>> deleteLesson(LessonModel lesson);

  Future<Result<List<AttendanceModel>>> getAttendances(LessonModel lesson);

  /// Upserts `attendances/{classeId}_{studentId}` for every entry, in batches.
  Future<Result<void>> saveAttendances(LessonModel lesson, Map<String, String> statusByStudent);

  Future<Result<List<DailypointModel>>> getDailypoints(LessonModel lesson);

  /// Upserts `dailypoints/{classeId}_{studentId}` (ints 0–20), in batches.
  Future<Result<void>> saveDailypoints(LessonModel lesson, Map<String, int> pointByStudent);
}
