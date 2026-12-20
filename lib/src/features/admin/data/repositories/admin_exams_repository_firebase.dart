import 'package:transcriptapp/src/features/testes/domain/models/student_answer_model.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';
import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/logic/exam_status.dart';
import '../../domain/models/admin_exam_model.dart';
import '../../domain/models/exam_question_model.dart';
import '../../domain/models/lesson_model.dart';
import '../services/admin_exams_services.dart';
import 'admin_exams_repository.dart';
import 'guard.dart';

class AdminExamsRepositoryFirebase implements AdminExamsRepository {
  const AdminExamsRepositoryFirebase(this._services);

  final AdminExamsServices _services;

  static const examLocked = AppException(
    'exam-locked',
    'Questions cannot be changed once the exam is open or closed.',
  );

  static Map<String, dynamic> _examFields({
    required String name,
    required LessonModel lesson,
    required int time,
    required bool excludeFromAverage,
  }) {
    if (time < 1 || time > 600) {
      throw AppException('invalid-argument', 'Exam time $time is outside 1–600 minutes.');
    }
    return {
      'name': name.trim(),
      'time': time,
      'excludeFromAverage': excludeFromAverage,
      'classeId': lesson.id,
      'classe': lesson.classeMap,
    };
  }

  Future<AdminExamModel> _exam(String id) async {
    final json = await _services.getExam(id);
    if (json == null) throw const AppException('not-found', 'Exam not found.');
    return AdminExamModel.fromJson(json);
  }

  Future<void> _requireEditable(String examId) async {
    if ((await _exam(examId)).questionsLocked) throw examLocked;
  }

  @override
  Future<Result<List<AdminExamModel>>> getExams(String courseId) =>
      guard(() async => (await _services.getExams(courseId)).map(AdminExamModel.fromJson).toList());

  @override
  Future<Result<AdminExamModel>> getExam(String id) => guard(() => _exam(id));

  @override
  Future<Result<String>> createExam({
    required String courseId,
    required String name,
    required LessonModel lesson,
    required int time,
    required bool excludeFromAverage,
  }) =>
      guard(() {
        if (lesson.courseId != courseId) {
          throw const AppException('invalid-argument', 'The lesson belongs to another course.');
        }
        return _services.createExam({
          ..._examFields(name: name, lesson: lesson, time: time, excludeFromAverage: excludeFromAverage),
          'status': ExamStatus.pending,
          'courseId': courseId,
        });
      });

  @override
  Future<Result<void>> updateExam({
    required AdminExamModel exam,
    required String name,
    required LessonModel lesson,
    required int time,
    required bool excludeFromAverage,
  }) =>
      guard(() => _services.updateExam(
            exam.id,
            _examFields(name: name, lesson: lesson, time: time, excludeFromAverage: excludeFromAverage),
          ));

  @override
  Future<Result<void>> changeStatus(AdminExamModel exam, String status) => guard(() async {
        final current = await _exam(exam.id);
        if (!ExamStatus.canTransition(current.status, status)) {
          throw AppException('invalid-transition', 'Cannot go from ${current.status} to $status.');
        }
        await _services.updateExam(exam.id, {'status': status});
      });

  @override
  Future<Result<void>> deleteExam(AdminExamModel exam) => guard(() async {
        final questions = await _services.getQuestions(exam.id);
        await _services.commit([
          for (final q in questions) FirestoreWrite.delete('exams/${exam.id}/questions/${q['id']}'),
          FirestoreWrite.delete('exams/${exam.id}'),
        ]);
      });

  @override
  Future<Result<List<ExamQuestionModel>>> getQuestions(String examId) =>
      guard(() async => (await _services.getQuestions(examId)).map(ExamQuestionModel.fromJson).toList());

  @override
  Future<Result<ExamQuestionModel>> saveQuestion(String examId, ExamQuestionModel question) => guard(() async {
        await _requireEditable(examId);
        final saved = question.id.isEmpty ? question.copyWith(id: _services.newQuestionId(examId)) : question;
        await _services.setQuestion(examId, saved.id, saved.toFirestore());
        return saved;
      });

  @override
  Future<Result<void>> deleteQuestion(String examId, String questionId) => guard(() async {
        await _requireEditable(examId);
        await _services.commit([FirestoreWrite.delete('exams/$examId/questions/$questionId')]);
      });

  @override
  Future<Result<void>> updateQuestionOrders(String examId, List<ExamQuestionModel> questions) => guard(() async {
        if (questions.isEmpty) return;
        await _requireEditable(examId);
        await _services.commit([
          for (final q in questions) FirestoreWrite.update('exams/$examId/questions/${q.id}', {'order': q.order}),
        ]);
      });

  @override
  Future<Result<List<TesteModel>>> getResults(AdminExamModel exam) => guard(() async =>
      (await _services.getExamTests(examId: exam.id, courseId: exam.courseId)).map(TesteModel.fromJson).toList());

  @override
  Future<Result<List<TesteModel>>> getLatestResults(String courseId, {int limit = 5}) =>
      guard(() async => (await _services.getLatestResults(courseId, limit: limit)).map(TesteModel.fromJson).toList());

  @override
  Future<Result<List<StudentAnswerModel>>> getTestAnswers({
    required String examId,
    required String testId,
  }) =>
      guard(() async {
        final results = await Future.wait([
          _services.getTestAnswers(testId),
          _services.getQuestions(examId),
        ]);
        final order = {for (final q in results[1]) q['id']: (q['order'] as num? ?? 0).toInt()};
        return results[0].map(StudentAnswerModel.fromJson).toList()
          ..sort((a, b) => (order[a.id] ?? 0).compareTo(order[b.id] ?? 0));
      });
}
