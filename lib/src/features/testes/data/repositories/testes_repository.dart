import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/student_answer_model.dart';
import '../../domain/models/teste_model.dart';
import '../../domain/models/teste_play_model.dart';
import '../../domain/models/teste_report_model.dart';

abstract class TestesRepository {
  Future<Result<List<TesteModel>>> getListTestes(String studentId);

  /// Last [limit] closed tests + `stats.testesReportAverage`.
  Future<Result<TesteReportModel>> getTesteReport({
    required String studentId,
    int limit,
  });

  Future<Result<TesteModel>> getItemTeste(String id);

  /// Starts (or resumes) a test: questions without answer key + timing.
  Future<Result<TestePlayModel>> startTeste(String testeId);

  /// Submits `{questionId: answerId}` and returns the closed test.
  /// When the time limit was exceeded the test comes back as `missing`
  /// with [TesteModel.expired] set.
  Future<Result<TesteModel>> postStudentAnswers({
    required String testeId,
    required Map<String, String> selectedAnswers,
  });

  /// Corrected answers; only readable once the exam is finished
  /// (fails with `permission-denied` before that).
  Future<Result<List<StudentAnswerModel>>> getListStudentAnswers(String testeId);
}
