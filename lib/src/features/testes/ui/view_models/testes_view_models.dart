import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/student_score_view_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/testes_repository.dart';
import '../../domain/models/student_answer_model.dart';
import '../../domain/models/teste_model.dart';
import '../../domain/models/teste_play_model.dart';
import '../../domain/models/teste_report_model.dart';

part 'testes_view_models.g.dart';

T _unwrap<T>(Result<T> result) => switch (result) {
      Ok(:final value) => value,
      Error(:final error) => throw error,
    };

@riverpod
Future<List<TesteModel>> getAllTestesViewModel(Ref ref) async {
  final studentId = requireUid(ref);
  return _unwrap(await getIt<TestesRepository>().getListTestes(studentId));
}

@riverpod
Future<TesteReportModel> getReportTestesViewModel(Ref ref) async {
  final studentId = requireUid(ref);
  return _unwrap(await getIt<TestesRepository>().getTesteReport(studentId: studentId));
}

/// Calls `startTest` once per screen visit (questions + countdown data).
@riverpod
Future<TestePlayModel> startTesteViewModel(Ref ref, {required String testeId}) async {
  return _unwrap(await getIt<TestesRepository>().startTeste(testeId));
}

/// Corrected answers; fails with `permission-denied` until the exam is closed.
@riverpod
Future<List<StudentAnswerModel>> studentAnswersViewModel(Ref ref, {required String testeId}) async {
  final answers = _unwrap(await getIt<TestesRepository>().getListStudentAnswers(testeId));
  return [...answers]..sort((a, b) => a.id.compareTo(b.id));
}

@riverpod
class TestesViewModel extends _$TestesViewModel {
  @override
  FutureOr<void> build() {}

  /// Submits the answers. On success returns the closed test (which may be
  /// `missing` with `expired == true` when the time limit was exceeded).
  Future<Result<TesteModel>> sendStudentAnswers({
    required Map<String, String> selectedAnswers,
    required String testeId,
  }) async {
    state = const AsyncLoading();
    final result = await getIt<TestesRepository>().postStudentAnswers(
      testeId: testeId,
      selectedAnswers: selectedAnswers,
    );
    state = const AsyncData(null);
    if (result is Ok<TesteModel>) {
      ref.invalidate(getAllTestesViewModelProvider);
      ref.invalidate(getReportTestesViewModelProvider);
      ref.invalidate(studentScoreViewModelProvider);
    }
    return result;
  }
}
