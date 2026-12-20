import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;
import 'package:transcriptapp/src/features/attendances/domain/models/attendance_model.dart';
import 'package:transcriptapp/src/features/dailypoints/domain/models/dailypoint_model.dart';
import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/lesson_model.dart';
import '../services/admin_lessons_services.dart';
import '../services/admin_write_builders.dart';
import 'admin_lessons_repository.dart';
import 'guard.dart';

class AdminLessonsRepositoryFirebase implements AdminLessonsRepository {
  const AdminLessonsRepositoryFirebase(this._services);

  final AdminLessonsServices _services;

  static const _attendances = 'attendances';
  static const _dailypoints = 'dailypoints';

  @override
  Future<Result<List<LessonModel>>> getLessons(String courseId) =>
      guard(() async => (await _services.getLessons(courseId)).map(LessonModel.fromJson).toList());

  @override
  Future<Result<LessonModel>> getLesson(String id) => guard(() async {
        final json = await _services.getLesson(id);
        if (json == null) throw const AppException('not-found', 'Lesson not found.');
        return LessonModel.fromJson(json);
      });

  @override
  Future<Result<String>> createLesson({
    required String courseId,
    required String summary,
    required DateTime date,
  }) =>
      guard(() => _services.createLesson({
            'summary': summary.trim(),
            'courseId': courseId,
            'date': Timestamp.fromDate(date),
          }));

  @override
  Future<Result<void>> updateLesson({
    required String id,
    required String summary,
    required DateTime date,
  }) =>
      guard(() => _services.updateLesson(id, {
            'summary': summary.trim(),
            'date': Timestamp.fromDate(date),
          }));

  @override
  Future<Result<void>> deleteLesson(LessonModel lesson) => guard(() async {
        final records = await Future.wait([
          _records(_attendances, lesson),
          _records(_dailypoints, lesson),
        ]);
        await _services.commit([
          for (final doc in records[0]) FirestoreWrite.delete('$_attendances/${doc['id']}'),
          for (final doc in records[1]) FirestoreWrite.delete('$_dailypoints/${doc['id']}'),
          FirestoreWrite.delete('classes/${lesson.id}'),
        ]);
      });

  Future<List<Map<String, dynamic>>> _records(String collection, LessonModel lesson) =>
      _services.getLessonRecords(collection, courseId: lesson.courseId, classeId: lesson.id);

  Future<Set<String>> _existingIds(String collection, LessonModel lesson) async =>
      {for (final doc in await _records(collection, lesson)) doc['id'] as String};

  @override
  Future<Result<List<AttendanceModel>>> getAttendances(LessonModel lesson) =>
      guard(() async => (await _records(_attendances, lesson)).map(AttendanceModel.fromJson).toList());

  @override
  Future<Result<void>> saveAttendances(LessonModel lesson, Map<String, String> statusByStudent) => guard(() async {
        if (statusByStudent.isEmpty) return;
        await _services.commit(AdminWriteBuilders.attendances(
          lesson: lesson,
          statusByStudent: statusByStudent,
          existingIds: await _existingIds(_attendances, lesson),
        ));
      });

  @override
  Future<Result<List<DailypointModel>>> getDailypoints(LessonModel lesson) =>
      guard(() async => (await _records(_dailypoints, lesson)).map(DailypointModel.fromJson).toList());

  @override
  Future<Result<void>> saveDailypoints(LessonModel lesson, Map<String, int> pointByStudent) => guard(() async {
        if (pointByStudent.isEmpty) return;
        await _services.commit(AdminWriteBuilders.dailypoints(
          lesson: lesson,
          pointByStudent: pointByStudent,
          existingIds: await _existingIds(_dailypoints, lesson),
        ));
      });
}
