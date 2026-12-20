import 'package:transcriptapp/src/core/constants.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/question_model.dart';
import '../../domain/models/student_answer_model.dart';
import '../../domain/models/teste_model.dart';
import '../../domain/models/teste_play_model.dart';
import '../../domain/models/teste_report_model.dart';
import '../services/testes_firebase_services.dart';
import 'testes_repository.dart';

class TestesRepositoryFirebase implements TestesRepository {
  const TestesRepositoryFirebase(this._services);

  final TestesFirebaseServices _services;

  @override
  Future<Result<List<TesteModel>>> getListTestes(String studentId) async {
    try {
      final docs = await _services.getTestes(studentId);
      return Result.ok(docs.map(TesteModel.fromJson).toList());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<TesteReportModel>> getTesteReport({
    required String studentId,
    int limit = AppConstants.lastTestesLimit,
  }) async {
    try {
      final docs = await _services.getClosedTestes(studentId, limit: limit);
      final stats = await _services.getStats(studentId);
      return Result.ok(TesteReportModel(
        average: (stats?['testesReportAverage'] as num? ?? 0).toDouble(),
        testes: docs.map(TesteModel.fromJson).toList(),
      ));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<TesteModel>> getItemTeste(String id) async {
    try {
      final json = await _services.getTeste(id);
      if (json == null) throw const AppException('not-found', 'Test not found.');
      return Result.ok(TesteModel.fromJson(json));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<TestePlayModel>> startTeste(String testeId) async {
    try {
      final raw = await _services.startTest(testeId);
      final questions = raw
          .cast<Map<String, dynamic>>()
          .map(QuestionModel.fromJson)
          .toList()
        ..sort((a, b) => a.order.compareTo(b.order));
      // The callable sets `startedAt`; read it back for the countdown.
      final json = await _services.getTeste(testeId);
      if (json == null) throw const AppException('not-found', 'Test not found.');
      final teste = TesteModel.fromJson(json);
      return Result.ok(TestePlayModel(
        testeId: testeId,
        questions: questions,
        startedAt: teste.startedAt ?? DateTime.now(),
        timeMinutes: teste.exam.time,
      ));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<TesteModel>> postStudentAnswers({
    required String testeId,
    required Map<String, String> selectedAnswers,
  }) async {
    try {
      final json = await _services.submitTest(testId: testeId, selectedAnswers: selectedAnswers);
      return Result.ok(TesteModel.fromJson(json));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<List<StudentAnswerModel>>> getListStudentAnswers(String testeId) async {
    try {
      final docs = await _services.getStudentAnswers(testeId);
      return Result.ok(docs.map(StudentAnswerModel.fromJson).toList());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
