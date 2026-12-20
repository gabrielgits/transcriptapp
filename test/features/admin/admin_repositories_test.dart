import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_exams_repository_firebase.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_lessons_repository_firebase.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_users_repository_firebase.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_exams_services.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_lessons_services.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_users_services.dart';
import 'package:transcriptapp/src/features/admin/domain/models/admin_exam_model.dart';
import 'package:transcriptapp/src/features/admin/domain/models/exam_question_model.dart';
import 'package:transcriptapp/src/features/admin/domain/models/lesson_model.dart';
import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/result.dart';

class MockExamsServices extends Mock implements AdminExamsServices {}

class MockLessonsServices extends Mock implements AdminLessonsServices {}

class MockUsersServices extends Mock implements AdminUsersServices {}

String? errorCode(Result<Object?> result) => switch (result) {
      Error(:final error) => error is AppException ? error.code : '$error',
      Ok() => null,
    };

void main() {
  setUpAll(() => registerFallbackValue(<FirestoreWrite>[]));

  group('AdminExamsRepositoryFirebase', () {
    late MockExamsServices services;
    late AdminExamsRepositoryFirebase repository;

    Map<String, dynamic> examJson(String status) => {
          'id': 'e1',
          'name': 'Exam',
          'status': status,
          'time': 30,
          'courseId': 'c1',
          'classeId': 'cl1',
          'classe': {'id': 'cl1', 'summary': 'Intro', 'courseId': 'c1'},
        };

    setUp(() {
      services = MockExamsServices();
      repository = AdminExamsRepositoryFirebase(services);
    });

    test('saveQuestion assigns a new id while the exam is pending', () async {
      when(() => services.getExam('e1')).thenAnswer((_) async => examJson('pending'));
      when(() => services.newQuestionId('e1')).thenReturn('q-new');
      when(() => services.setQuestion(any(), any(), any())).thenAnswer((_) async {});

      const question = ExamQuestionModel(
        question: 'Q',
        order: 1,
        answers: [AnswerOptionModel(id: 'a', line: 'A', answer: 'x')],
        correctAnswerId: 'a',
        correctLine: 'A',
      );
      final result = await repository.saveQuestion('e1', question);

      expect((result as Ok<ExamQuestionModel>).value.id, 'q-new');
      verify(() => services.setQuestion('e1', 'q-new', question.toFirestore())).called(1);
    });

    test('question writes are blocked once the exam is ongoing or finished', () async {
      for (final status in ['ongoing', 'finished']) {
        when(() => services.getExam('e1')).thenAnswer((_) async => examJson(status));
        expect(errorCode(await repository.saveQuestion('e1', const ExamQuestionModel(id: 'q1'))), 'exam-locked');
        expect(errorCode(await repository.deleteQuestion('e1', 'q1')), 'exam-locked');
        expect(
          errorCode(await repository.updateQuestionOrders('e1', const [ExamQuestionModel(id: 'q1', order: 2)])),
          'exam-locked',
        );
      }
      verifyNever(() => services.setQuestion(any(), any(), any()));
      verifyNever(() => services.commit(any()));
    });

    test('changeStatus follows the lifecycle using the stored status', () async {
      when(() => services.getExam('e1')).thenAnswer((_) async => examJson('pending'));
      when(() => services.updateExam(any(), any())).thenAnswer((_) async {});
      const exam = AdminExamModel(id: 'e1', courseId: 'c1');

      expect(errorCode(await repository.changeStatus(exam, 'finished')), 'invalid-transition');
      expect(await repository.changeStatus(exam, 'ongoing'), isA<Ok<void>>());
      verify(() => services.updateExam('e1', {'status': 'ongoing'})).called(1);
    });

    test('createExam writes a pending exam with the lesson snapshot', () async {
      when(() => services.createExam(any())).thenAnswer((_) async => 'e9');
      final lesson = LessonModel(id: 'cl1', summary: 'Intro', courseId: 'c1', date: DateTime(2026));

      final result = await repository.createExam(
        courseId: 'c1',
        name: ' Final ',
        lesson: lesson,
        time: 45,
        excludeFromAverage: true,
      );

      expect((result as Ok<String>).value, 'e9');
      verify(() => services.createExam({
            'name': 'Final',
            'time': 45,
            'excludeFromAverage': true,
            'classeId': 'cl1',
            'classe': {'id': 'cl1', 'summary': 'Intro', 'courseId': 'c1'},
            'status': 'pending',
            'courseId': 'c1',
          })).called(1);
      expect(
        errorCode(await repository.createExam(
          courseId: 'c1',
          name: 'X',
          lesson: lesson,
          time: 601,
          excludeFromAverage: false,
        )),
        'invalid-argument',
      );
    });
  });

  group('AdminLessonsRepositoryFirebase', () {
    late MockLessonsServices services;
    late AdminLessonsRepositoryFirebase repository;
    final lesson = LessonModel(id: 'cl1', summary: 'Intro', courseId: 'c1', date: DateTime(2026));

    setUp(() {
      services = MockLessonsServices();
      repository = AdminLessonsRepositoryFirebase(services);
      when(() => services.commit(any())).thenAnswer((_) async {});
    });

    test('saveAttendances merges existing records and creates the others in one batch', () async {
      when(() => services.getLessonRecords('attendances', courseId: 'c1', classeId: 'cl1')).thenAnswer(
        (_) async => [
          {'id': 'cl1_s1', 'status': 'absent', 'studentId': 's1'},
        ],
      );

      final result = await repository.saveAttendances(lesson, {'s1': 'present', 's2': 'absent'});

      expect(result, isA<Ok<void>>());
      final writes = verify(() => services.commit(captureAny())).captured.single as List<FirestoreWrite>;
      expect({for (final w in writes) w.path: w.merge}, {'attendances/cl1_s1': true, 'attendances/cl1_s2': false});
    });

    test('deleteLesson removes its attendances, daily points and the lesson', () async {
      when(() => services.getLessonRecords(any(), courseId: 'c1', classeId: 'cl1')).thenAnswer(
        (inv) async => [
          {'id': 'cl1_s1'},
        ],
      );

      await repository.deleteLesson(lesson);

      final writes = verify(() => services.commit(captureAny())).captured.single as List<FirestoreWrite>;
      expect(writes.map((w) => w.type).toSet(), {FirestoreWriteType.delete});
      expect(writes.map((w) => w.path), ['attendances/cl1_s1', 'dailypoints/cl1_s1', 'classes/cl1']);
    });

    test('invalid daily points are reported as errors without writing', () async {
      when(() => services.getLessonRecords(any(), courseId: 'c1', classeId: 'cl1')).thenAnswer((_) async => []);
      expect(errorCode(await repository.saveDailypoints(lesson, {'s1': 25})), 'invalid-argument');
      verifyNever(() => services.commit(any()));
    });
  });

  group('AdminUsersRepositoryFirebase', () {
    late MockUsersServices services;
    late AdminUsersRepositoryFirebase repository;

    setUp(() {
      services = MockUsersServices();
      repository = AdminUsersRepositoryFirebase(services);
      when(() => services.createUser(any())).thenAnswer((_) async => 'uid1');
    });

    test('createStudent normalises the phone and passes the course', () async {
      await repository.createStudent(name: ' Ana ', phone: '+244 923-000 009', password: 'secret1', courseId: 'c1');
      verify(() => services.createUser({
            'role': 'student',
            'name': 'Ana',
            'phone': '244923000009',
            'password': 'secret1',
            'courseId': 'c1',
          })).called(1);
    });

    test('invalid phone or staff role never reach the callable', () async {
      expect(
        errorCode(await repository.createStudent(name: 'A', phone: '12', password: 'secret1', courseId: 'c1')),
        'invalid-phone',
      );
      expect(
        errorCode(await repository.createStaff(name: 'A', email: 'a@b.co', password: 'secret1', role: 'student')),
        'invalid-argument',
      );
      verifyNever(() => services.createUser(any()));
    });

    test('setActive writes only the status', () async {
      when(() => services.updateUser(any(), any())).thenAnswer((_) async {});
      await repository.setActive(uid: 'u1', active: false);
      verify(() => services.updateUser('u1', {'status': 'inactive'})).called(1);
    });

    test('student detail treats unreadable stats as missing', () async {
      when(() => services.getUser('s1')).thenAnswer(
        (_) async => {'id': 's1', 'role': 'student', 'name': 'Ana', 'courseId': 'c1'},
      );
      when(() => services.getStudentStats('s1')).thenThrow(const AppException('permission-denied'));
      when(() => services.getStudentRecords(any(), studentId: 's1', courseId: 'c1')).thenAnswer((_) async => []);

      final result = await repository.getStudentDetail('s1');

      final detail = (result as Ok).value;
      expect(detail.stats, isNull);
      expect(detail.student.name, 'Ana');
    });
  });
}
