import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transcriptapp/src/features/attendances/domain/models/attendance_report_model.dart';
import 'package:transcriptapp/src/features/auth/domain/models/student_model.dart';
import 'package:transcriptapp/src/features/auth/domain/models/student_score_model.dart';
import 'package:transcriptapp/src/features/notifications/domain/models/notification_model.dart';
import 'package:transcriptapp/src/features/testes/domain/models/student_answer_model.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';

void main() {
  final created = Timestamp.fromDate(DateTime.utc(2026, 1, 10));

  test('TesteModel parses a Firestore test document', () {
    final teste = TesteModel.fromJson({
      'id': 'exam1_uid1',
      'status': 'pending',
      'score': 0, // ints from Firestore
      'points': 0,
      'examId': 'exam1',
      'courseId': 'c1',
      'studentId': 'uid1',
      'startedAt': null,
      'createdAt': created,
      'excludeFromAverage': false,
      'exam': {
        'id': 'exam1',
        'name': 'Exam 1',
        'status': 'pending',
        'time': 45,
        'courseId': 'c1',
        'classeId': 'cl1',
        'classe': null,
        'createdAt': created,
      },
    });
    expect(teste.id, 'exam1_uid1');
    expect(teste.score, 0.0);
    expect(teste.exam.time, 45);
    expect(teste.exam.classe.summary, '');
    expect(teste.isOpen, isTrue);
    expect(teste.exam.isOpen, isFalse);
    expect(teste.startedAt, isNull);
  });

  test('TesteModel parses the submitTest callable result (ISO dates, expired)', () {
    final teste = TesteModel.fromJson({
      'id': 'exam1_uid1',
      'status': 'missing',
      'expired': true,
      'score': 0,
      'correctCount': 0,
      'questionCount': 0,
      'createdAt': '2026-01-10T00:00:00.000Z',
      'startedAt': '2026-01-10T08:00:00.000Z',
      'finishedAt': '2026-01-10T09:00:00.000Z',
      'exam': {'id': 'exam1', 'name': 'Exam 1', 'createdAt': null},
    });
    expect(teste.expired, isTrue);
    expect(teste.isClosed, isTrue);
    expect(teste.startedAt, DateTime.utc(2026, 1, 10, 8));
  });

  test('StudentAnswerModel exposes the correct answer from the snapshot', () {
    final answer = StudentAnswerModel.fromJson({
      'id': 'q1',
      'studentId': 'uid1',
      'testeId': 't1',
      'answerId': 'a',
      'correct': false,
      'question': {
        'id': 'q1',
        'question': '2 + 2?',
        'examId': 'exam1',
        'answers': [
          {'id': 'a', 'line': 'A', 'answer': '3', 'questionId': 'q1'},
          {'id': 'b', 'line': 'B', 'answer': '4', 'questionId': 'q1'},
        ],
        'correctAnswerId': 'b',
        'correctLine': 'B',
      },
      'answer': {'id': 'a', 'line': 'A', 'answer': '3', 'questionId': 'q1'},
      'createdAt': created,
    });
    expect(answer.correctAnswer?.answer, '4');
    expect(answer.answer?.id, 'a');
  });

  test('StudentModel parses users/{uid} with attached course', () {
    final student = StudentModel.fromJson({
      'id': 'uid1',
      'role': 'student',
      'name': 'Ana',
      'phone': '923000001',
      'photo': '',
      'status': 'active',
      'courseId': 'c1',
      'createdAt': created,
      'course': {'id': 'c1', 'name': 'Math', 'room': 'A1', 'teacherName': 'Prof'},
    });
    expect(student.course.teacherName, 'Prof');
    expect(student.isStaff, isFalse);
    expect(const StudentModel(role: 'teacher').isStaff, isTrue);
  });

  test('stats document maps to the report models', () {
    final stats = <String, dynamic>{
      'testesAverage': 12,
      'attendancesPercent': 75.5,
      'dailypointsAverageFinal': 1.5,
      'finalAverage': 13.5,
      'attendancesCountAll': 4,
      'attendancesCountPresent': 3,
      'attendancesCountAbsent': 1,
      'updatedAt': created,
    };
    final score = StudentScoreModel.fromJson(stats);
    expect(score.testesAverage, 12.0);
    expect(score.finalAverage, 13.5);
    final report = AttendanceReportModel.fromStats(stats);
    expect(report.countPresent, 3);
    expect(report.percent, 75.5);
  });

  test('NotificationModel parses date Timestamp and state', () {
    final n = NotificationModel.fromJson({
      'id': 'n1',
      'studentId': 'uid1',
      'title': 'New test available',
      'text': 'Exam 1',
      'state': 'new',
      'type': 'test',
      'date': created,
    });
    expect(n.isNew, isTrue);
    expect(n.date.toUtc(), DateTime.utc(2026, 1, 10));
  });
}
