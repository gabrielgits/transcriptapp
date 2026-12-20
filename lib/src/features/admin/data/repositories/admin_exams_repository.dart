import 'package:transcriptapp/src/features/testes/domain/models/student_answer_model.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/admin_exam_model.dart';
import '../../domain/models/exam_question_model.dart';
import '../../domain/models/lesson_model.dart';

abstract class AdminExamsRepository {
  /// Exams of a course, newest first.
  Future<Result<List<AdminExamModel>>> getExams(String courseId);

  Future<Result<AdminExamModel>> getExam(String id);

  /// Creates the exam as `pending`: the backend immediately provisions one test
  /// per student (listed, not startable) — i.e. creating publishes the exam.
  Future<Result<String>> createExam({
    required String courseId,
    required String name,
    required LessonModel lesson,
    required int time,
    required bool excludeFromAverage,
  });

  Future<Result<void>> updateExam({
    required AdminExamModel exam,
    required String name,
    required LessonModel lesson,
    required int time,
    required bool excludeFromAverage,
  });

  /// Moves the exam to the next lifecycle status (`pending -> ongoing -> finished`).
  /// Fails with `invalid-transition` otherwise.
  Future<Result<void>> changeStatus(AdminExamModel exam, String status);

  /// Deletes the questions and the exam (its tests are removed by the backend).
  Future<Result<void>> deleteExam(AdminExamModel exam);

  /// Questions ordered by `order`.
  Future<Result<List<ExamQuestionModel>>> getQuestions(String examId);

  /// Creates (empty id) or replaces a question. Fails with `exam-locked`
  /// once the exam is no longer `pending`. Returns the saved question.
  Future<Result<ExamQuestionModel>> saveQuestion(String examId, ExamQuestionModel question);

  Future<Result<void>> deleteQuestion(String examId, String questionId);

  /// Writes the new `order` of [questions] in one batch.
  Future<Result<void>> updateQuestionOrders(String examId, List<ExamQuestionModel> questions);

  /// Tests of an exam (one per student), unsorted.
  Future<Result<List<TesteModel>>> getResults(AdminExamModel exam);

  /// Latest submitted tests of a course, newest first.
  Future<Result<List<TesteModel>>> getLatestResults(String courseId, {int limit});

  /// Submitted answers of a test, in question order when known.
  Future<Result<List<StudentAnswerModel>>> getTestAnswers({
    required String examId,
    required String testId,
  });
}
