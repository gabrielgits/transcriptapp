import 'package:flutter_test/flutter_test.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_write_builders.dart';
import 'package:transcriptapp/src/features/admin/domain/models/lesson_model.dart';
import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';

void main() {
  final lesson = LessonModel(id: 'cl1', summary: 'Intro', courseId: 'c1', date: DateTime(2026, 1, 1));

  group('attendances', () {
    test('creates new records with createdAt and merges existing ones', () {
      final writes = AdminWriteBuilders.attendances(
        lesson: lesson,
        statusByStudent: {'s1': 'present', 's2': 'absent'},
        existingIds: {'cl1_s2'},
      );
      expect(writes, hasLength(2));

      final created = writes.firstWhere((w) => w.path == 'attendances/cl1_s1');
      expect(created.type, FirestoreWriteType.set);
      expect(created.merge, isFalse);
      expect(created.serverTimestamps, {'createdAt'});
      expect(created.data, {
        'status': 'present',
        'studentId': 's1',
        'courseId': 'c1',
        'classeId': 'cl1',
        'classe': {'id': 'cl1', 'summary': 'Intro', 'courseId': 'c1'},
      });

      final updated = writes.firstWhere((w) => w.path == 'attendances/cl1_s2');
      expect(updated.merge, isTrue);
      expect(updated.serverTimestamps, isEmpty);
      expect(updated.data!['status'], 'absent');
      // Rules require courseId / studentId to stay unchanged on update.
      expect(updated.data!['courseId'], 'c1');
      expect(updated.data!['studentId'], 's2');
    });

    test('rejects unknown statuses', () {
      expect(
        () => AdminWriteBuilders.attendances(lesson: lesson, statusByStudent: {'s1': 'late'}, existingIds: {}),
        throwsA(isA<AppException>().having((e) => e.code, 'code', 'invalid-argument')),
      );
    });
  });

  group('dailypoints', () {
    test('writes int points with the lesson snapshot', () {
      final writes = AdminWriteBuilders.dailypoints(
        lesson: lesson,
        pointByStudent: {'s1': 0, 's2': 20},
        existingIds: {},
      );
      expect(writes.map((w) => w.path), ['dailypoints/cl1_s1', 'dailypoints/cl1_s2']);
      expect(writes.map((w) => w.data!['point']), [0, 20]);
      expect(writes.every((w) => w.data!['classe'] is Map && w.serverTimestamps.contains('createdAt')), isTrue);
    });

    test('rejects points outside 0–20', () {
      for (final p in [-1, 21]) {
        expect(
          () => AdminWriteBuilders.dailypoints(lesson: lesson, pointByStudent: {'s1': p}, existingIds: {}),
          throwsA(isA<AppException>()),
        );
      }
    });
  });

  test('notifications: one doc per student with state new / type info / server date', () {
    var n = 0;
    final writes = AdminWriteBuilders.notifications(
      courseId: 'c1',
      studentIds: ['s1', 's2'],
      title: ' Hello ',
      text: ' World ',
      newId: () => 'n${++n}',
    );
    expect(writes.map((w) => w.path), ['notifications/n1', 'notifications/n2']);
    expect(writes.first.data, {
      'studentId': 's1',
      'courseId': 'c1',
      'title': 'Hello',
      'text': 'World',
      'state': 'new',
      'type': 'info',
    });
    expect(writes.first.serverTimestamps, {'date'});
  });

  test('recordId is {classeId}_{studentId}', () {
    expect(AdminWriteBuilders.recordId('cl1', 's9'), 'cl1_s9');
  });
}
