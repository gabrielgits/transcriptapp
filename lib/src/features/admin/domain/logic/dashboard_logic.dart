import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';

import '../models/admin_exam_model.dart';
import '../models/admin_views_models.dart';
import '../models/student_stats_model.dart';
import '../models/user_account_model.dart';

/// Pure aggregation behind the dashboard cards.
abstract final class DashboardLogic {
  /// Mean `finalAverage` over the stats of [students]; `null` when none has stats.
  static double? averageFinal(List<UserAccountModel> students, Map<String, StudentStatsModel> stats) {
    final values = [
      for (final s in students)
        if (stats[s.id] != null) stats[s.id]!.finalAverage,
    ];
    if (values.isEmpty) return null;
    return values.reduce((a, b) => a + b) / values.length;
  }

  /// Published (`pending`) or open (`ongoing`) exams.
  static int openExamCount(List<AdminExamModel> exams) => exams.where((e) => !e.isFinished).length;

  /// Joins tests with student names (unknown students keep an empty name).
  static List<ExamResultModel> withNames(List<TesteModel> tests, List<UserAccountModel> students) {
    final names = {for (final s in students) s.id: s.name};
    return [for (final t in tests) ExamResultModel(teste: t, studentName: names[t.studentId] ?? '')];
  }

  static CourseDashboardModel build({
    required CourseModel course,
    required List<UserAccountModel> students,
    required Map<String, StudentStatsModel> stats,
    required List<AdminExamModel> exams,
    required List<TesteModel> latestTests,
  }) {
    return CourseDashboardModel(
      course: course,
      studentCount: students.length,
      openExamCount: openExamCount(exams),
      averageFinal: averageFinal(students, stats),
      latestResults: withNames(latestTests, students),
    );
  }
}
