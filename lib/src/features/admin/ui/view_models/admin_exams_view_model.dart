import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/features/testes/domain/models/student_answer_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/admin_exams_repository.dart';
import '../../data/repositories/admin_users_repository.dart';
import '../../domain/logic/dashboard_logic.dart';
import '../../domain/logic/question_draft.dart';
import '../../domain/models/admin_exam_model.dart';
import '../../domain/models/admin_views_models.dart';
import '../../domain/models/exam_question_model.dart';
import '../../domain/models/lesson_model.dart';
import 'admin_accounts_view_model.dart';
import 'admin_dashboard_view_model.dart';
import 'admin_result.dart';

part 'admin_exams_view_model.g.dart';

@riverpod
Future<List<AdminExamModel>> courseExams(Ref ref, String courseId) async =>
    unwrap(await getIt<AdminExamsRepository>().getExams(courseId));

@riverpod
Future<AdminExamModel> adminExam(Ref ref, String examId) async =>
    unwrap(await getIt<AdminExamsRepository>().getExam(examId));

/// Tests of an exam with student names, sorted by name.
@riverpod
Future<List<ExamResultModel>> examResults(Ref ref, String examId) async {
  final exam = await ref.watch(adminExamProvider(examId).future);
  final (tests, students) = await (
    getIt<AdminExamsRepository>().getResults(exam),
    getIt<AdminUsersRepository>().getStudents(exam.courseId),
  ).wait;
  return DashboardLogic.withNames(unwrap(tests), unwrap(students))
    ..sort((a, b) => a.studentName.toLowerCase().compareTo(b.studentName.toLowerCase()));
}

@riverpod
Future<List<StudentAnswerModel>> testAnswers(Ref ref, {required String examId, required String testId}) async =>
    unwrap(await getIt<AdminExamsRepository>().getTestAnswers(examId: examId, testId: testId));

/// Question editor of an exam (ordered by `order`).
@riverpod
class ExamQuestions extends _$ExamQuestions {
  AdminExamsRepository get _repository => getIt<AdminExamsRepository>();

  @override
  Future<List<ExamQuestionModel>> build(String examId) async => unwrap(await _repository.getQuestions(examId));

  /// Order for a new question.
  int nextOrder() => QuestionBuilder.nextOrder(state.valueOrNull ?? const []);

  Future<Result<ExamQuestionModel>> save(ExamQuestionModel question) async {
    final result = await _repository.saveQuestion(examId, question);
    if (result is Ok<ExamQuestionModel>) {
      final saved = result.value;
      final current = [...?state.valueOrNull];
      final index = current.indexWhere((q) => q.id == saved.id);
      if (index >= 0) {
        current[index] = saved;
      } else {
        current.add(saved);
      }
      current.sort((a, b) => a.order.compareTo(b.order));
      state = AsyncData(current);
    }
    return result;
  }

  Future<Result<void>> delete(String questionId) async {
    final result = await _repository.deleteQuestion(examId, questionId);
    if (result is Ok) {
      state = AsyncData([...?state.valueOrNull?.where((q) => q.id != questionId)]);
    }
    return result;
  }

  /// Optimistic reorder; reverts when the write fails.
  Future<Result<void>> reorder(int oldIndex, int newIndex) async {
    final previous = state.valueOrNull;
    if (previous == null) return const Result.ok(null);
    final changed = QuestionBuilder.reorder(previous, oldIndex, newIndex);
    if (changed.isEmpty) return const Result.ok(null);
    final byId = {for (final q in changed) q.id: q};
    state = AsyncData(
      [for (final q in previous) byId[q.id] ?? q]..sort((a, b) => a.order.compareTo(b.order)),
    );
    final result = await _repository.updateQuestionOrders(examId, changed);
    if (result is Error) state = AsyncData(previous);
    return result;
  }
}

@Riverpod(keepAlive: true)
class ExamsController extends _$ExamsController {
  AdminExamsRepository get _repository => getIt<AdminExamsRepository>();

  @override
  FutureOr<void> build() {}

  Future<Result<T>> _run<T>(String courseId, String? examId, Future<Result<T>> Function() action) async {
    state = const AsyncLoading();
    final result = await action();
    state = const AsyncData(null);
    if (result is Ok) {
      ref.invalidate(courseExamsProvider(courseId));
      if (examId != null) {
        ref.invalidate(adminExamProvider(examId));
        ref.invalidate(examResultsProvider(examId));
      }
      ref.invalidate(courseStatsProvider(courseId));
      ref.invalidate(adminDashboardProvider);
    }
    return result;
  }

  Future<Result<String>> create({
    required String courseId,
    required String name,
    required LessonModel lesson,
    required int time,
    required bool excludeFromAverage,
  }) =>
      _run(
        courseId,
        null,
        () => _repository.createExam(
          courseId: courseId,
          name: name,
          lesson: lesson,
          time: time,
          excludeFromAverage: excludeFromAverage,
        ),
      );

  Future<Result<void>> edit(
    AdminExamModel exam, {
    required String name,
    required LessonModel lesson,
    required int time,
    required bool excludeFromAverage,
  }) =>
      _run(
        exam.courseId,
        exam.id,
        () => _repository.updateExam(
          exam: exam,
          name: name,
          lesson: lesson,
          time: time,
          excludeFromAverage: excludeFromAverage,
        ),
      );

  Future<Result<void>> changeStatus(AdminExamModel exam, String status) =>
      _run(exam.courseId, exam.id, () => _repository.changeStatus(exam, status));

  Future<Result<void>> delete(AdminExamModel exam) => _run(exam.courseId, exam.id, () => _repository.deleteExam(exam));
}
