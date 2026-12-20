import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_exams_repository.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_lessons_repository.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_users_repository.dart';
import 'package:transcriptapp/src/features/admin/domain/models/exam_question_model.dart';
import 'package:transcriptapp/src/features/admin/domain/models/lesson_model.dart';
import 'package:transcriptapp/src/features/admin/domain/models/user_account_model.dart';
import 'package:transcriptapp/src/features/admin/ui/view_models/admin_exams_view_model.dart';
import 'package:transcriptapp/src/features/admin/ui/view_models/admin_lessons_view_model.dart';
import 'package:transcriptapp/src/features/attendances/domain/models/attendance_model.dart';
import 'package:transcriptapp/src/features/dailypoints/domain/models/dailypoint_model.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/result.dart';

class MockLessonsRepository extends Mock implements AdminLessonsRepository {}

class MockUsersRepository extends Mock implements AdminUsersRepository {}

class MockExamsRepository extends Mock implements AdminExamsRepository {}

void main() {
  final lesson = LessonModel(id: 'cl1', summary: 'Intro', courseId: 'c1', date: DateTime(2026));
  late MockLessonsRepository lessons;
  late MockUsersRepository users;
  late MockExamsRepository exams;
  late ProviderContainer container;

  setUpAll(() {
    registerFallbackValue(lesson);
    registerFallbackValue(<String, String>{});
    registerFallbackValue(<String, int>{});
    registerFallbackValue(<ExamQuestionModel>[]);
    registerFallbackValue(const ExamQuestionModel());
  });

  setUp(() {
    lessons = MockLessonsRepository();
    users = MockUsersRepository();
    exams = MockExamsRepository();
    getIt
      ..registerSingleton<AdminLessonsRepository>(lessons)
      ..registerSingleton<AdminUsersRepository>(users)
      ..registerSingleton<AdminExamsRepository>(exams);
    container = ProviderContainer();

    when(() => lessons.getLesson('cl1')).thenAnswer((_) async => Result.ok(lesson));
    when(() => users.getStudents('c1')).thenAnswer((_) async => const Result.ok([
          UserAccountModel(id: 's1', name: 'Ana'),
          UserAccountModel(id: 's2', name: 'Bruno'),
          UserAccountModel(id: 's3', name: 'Carla', status: 'inactive'),
          UserAccountModel(id: 's4', name: 'Duarte', status: 'inactive'),
        ]));
    when(() => lessons.getAttendances(any())).thenAnswer((_) async => Result.ok([
          AttendanceModel(studentId: 's2', status: 'absent', createdAt: DateTime(2026)),
          AttendanceModel(studentId: 's4', status: 'present', createdAt: DateTime(2026)),
        ]));
    when(() => lessons.getDailypoints(any())).thenAnswer((_) async => Result.ok([
          DailypointModel(studentId: 's1', point: 15, createdAt: DateTime(2026)),
        ]));
  });

  tearDown(() async {
    container.dispose();
    await getIt.reset();
  });

  group('lesson roster and sheets', () {
    test('roster keeps active students and inactive ones with records', () async {
      final roster = await container.read(lessonRosterProvider('cl1').future);
      expect(roster.students.map((s) => s.id), ['s1', 's2', 's4']);
      expect(roster.attendances, {'s2': 'absent', 's4': 'present'});
      expect(roster.dailypoints, {'s1': 15});
    });

    test('attendance sheet defaults to present, toggles and saves every student', () async {
      when(() => lessons.saveAttendances(any(), any())).thenAnswer((_) async => const Result.ok(null));
      final provider = attendanceSheetProvider('cl1');
      final sub = container.listen(provider, (_, __) {});

      expect(await container.read(provider.future), {'s1': 'present', 's2': 'absent', 's4': 'present'});

      final sheet = container.read(provider.notifier);
      sheet.setStatus('s1', 'absent');
      sheet.markAll('present');
      sheet.setStatus('s4', 'absent');
      expect(await sheet.save(), isA<Ok<void>>());

      verify(() => lessons.saveAttendances(lesson, {'s1': 'present', 's2': 'present', 's4': 'absent'})).called(1);
      sub.close();
    });

    test('daily point sheet saves graded students only and ignores out-of-range input', () async {
      when(() => lessons.saveDailypoints(any(), any())).thenAnswer((_) async => const Result.ok(null));
      final provider = dailypointSheetProvider('cl1');
      final sub = container.listen(provider, (_, __) {});
      await container.read(provider.future);

      final sheet = container.read(provider.notifier);
      sheet.setPoint('s2', 18);
      sheet.setPoint('s4', 25); // ignored
      sheet.setPoint('s1', null); // un-grade: left untouched on the server
      await sheet.save();

      verify(() => lessons.saveDailypoints(lesson, {'s2': 18})).called(1);
      sub.close();
    });
  });

  group('ExamQuestions', () {
    const q1 = ExamQuestionModel(id: 'q1', order: 1);
    const q2 = ExamQuestionModel(id: 'q2', order: 2);
    const q3 = ExamQuestionModel(id: 'q3', order: 3);

    setUp(() {
      when(() => exams.getQuestions('e1')).thenAnswer((_) async => const Result.ok([q1, q2, q3]));
    });

    test('reorder is optimistic and persists only the changed orders', () async {
      when(() => exams.updateQuestionOrders(any(), any())).thenAnswer((_) async => const Result.ok(null));
      final provider = examQuestionsProvider('e1');
      final sub = container.listen(provider, (_, __) {});
      await container.read(provider.future);

      await container.read(provider.notifier).reorder(2, 0);

      expect(container.read(provider).value!.map((q) => q.id), ['q3', 'q1', 'q2']);
      final changed = verify(() => exams.updateQuestionOrders('e1', captureAny())).captured.single
          as List<ExamQuestionModel>;
      expect({for (final q in changed) q.id: q.order}, {'q3': 1, 'q1': 2, 'q2': 3});
      sub.close();
    });

    test('reorder reverts when the write fails', () async {
      when(() => exams.updateQuestionOrders(any(), any()))
          .thenAnswer((_) async => const Result.error(AppException('exam-locked')));
      final provider = examQuestionsProvider('e1');
      final sub = container.listen(provider, (_, __) {});
      await container.read(provider.future);

      final result = await container.read(provider.notifier).reorder(0, 2);

      expect(result, isA<Error<void>>());
      expect(container.read(provider).value!.map((q) => q.id), ['q1', 'q2', 'q3']);
      sub.close();
    });

    test('save appends new questions in order', () async {
      const created = ExamQuestionModel(id: 'q4', order: 4);
      when(() => exams.saveQuestion('e1', any())).thenAnswer((_) async => const Result.ok(created));
      final provider = examQuestionsProvider('e1');
      final sub = container.listen(provider, (_, __) {});
      await container.read(provider.future);

      expect(container.read(provider.notifier).nextOrder(), 4);
      await container.read(provider.notifier).save(const ExamQuestionModel(order: 4));

      expect(container.read(provider).value!.map((q) => q.id), ['q1', 'q2', 'q3', 'q4']);
      sub.close();
    });
  });
}
