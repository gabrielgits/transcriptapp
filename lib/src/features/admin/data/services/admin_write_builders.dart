import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';

import '../../domain/models/lesson_model.dart';

/// Pure builders for the batched staff writes. They follow the rules in
/// `firestore.rules`: `courseId`, `studentId`, `classeId` and the denormalised
/// `classe` map are always present, `createdAt` is only set on create.
abstract final class AdminWriteBuilders {
  static const attendanceStatuses = {'pending', 'present', 'absent'};

  /// Recommended id of a per-lesson, per-student record.
  static String recordId(String classeId, String studentId) => '${classeId}_$studentId';

  /// `attendances/{classeId}_{studentId}` writes for [statusByStudent].
  /// Ids in [existingIds] are merged (keeping their `createdAt`).
  static List<FirestoreWrite> attendances({
    required LessonModel lesson,
    required Map<String, String> statusByStudent,
    required Set<String> existingIds,
  }) {
    return [
      for (final entry in statusByStudent.entries)
        _record(
          collection: 'attendances',
          lesson: lesson,
          studentId: entry.key,
          fields: {'status': _checkStatus(entry.value)},
          existingIds: existingIds,
        ),
    ];
  }

  /// `dailypoints/{classeId}_{studentId}` writes for [pointByStudent] (ints 0–20).
  ///
  /// Throws [AppException] `invalid-argument` for out-of-range points / unknown statuses.
  static List<FirestoreWrite> dailypoints({
    required LessonModel lesson,
    required Map<String, int> pointByStudent,
    required Set<String> existingIds,
  }) {
    return [
      for (final entry in pointByStudent.entries)
        _record(
          collection: 'dailypoints',
          lesson: lesson,
          studentId: entry.key,
          fields: {'point': _checkPoint(entry.value)},
          existingIds: existingIds,
        ),
    ];
  }

  /// One `notifications` doc per student; [newId] provides the document ids.
  static List<FirestoreWrite> notifications({
    required String courseId,
    required List<String> studentIds,
    required String title,
    required String text,
    required String Function() newId,
  }) {
    return [
      for (final studentId in studentIds)
        FirestoreWrite.set(
          'notifications/${newId()}',
          {
            'studentId': studentId,
            'courseId': courseId,
            'title': title.trim(),
            'text': text.trim(),
            'state': 'new',
            'type': 'info',
          },
          serverTimestamps: const {'date'},
        ),
    ];
  }

  static FirestoreWrite _record({
    required String collection,
    required LessonModel lesson,
    required String studentId,
    required Map<String, dynamic> fields,
    required Set<String> existingIds,
  }) {
    final id = recordId(lesson.id, studentId);
    final exists = existingIds.contains(id);
    return FirestoreWrite.set(
      '$collection/$id',
      {
        ...fields,
        'studentId': studentId,
        'courseId': lesson.courseId,
        'classeId': lesson.id,
        'classe': lesson.classeMap,
      },
      merge: exists,
      serverTimestamps: exists ? const {} : const {'createdAt'},
    );
  }

  static String _checkStatus(String status) {
    if (!attendanceStatuses.contains(status)) {
      throw AppException('invalid-argument', 'Invalid attendance status "$status".');
    }
    return status;
  }

  static int _checkPoint(int point) {
    if (point < 0 || point > 20) {
      throw AppException('invalid-argument', 'Daily point $point is outside 0–20.');
    }
    return point;
  }
}
