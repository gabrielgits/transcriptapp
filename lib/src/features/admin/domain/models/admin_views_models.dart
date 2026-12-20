import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:transcriptapp/src/features/attendances/domain/models/attendance_model.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';
import 'package:transcriptapp/src/features/dailypoints/domain/models/dailypoint_model.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';

import 'lesson_model.dart';
import 'student_stats_model.dart';
import 'user_account_model.dart';

part 'admin_views_models.freezed.dart';

/// A test joined with the name of its student (results tables).
@freezed
class ExamResultModel with _$ExamResultModel {
  const factory ExamResultModel({
    required TesteModel teste,
    @Default('') String studentName,
  }) = _ExamResultModel;
}

/// Per-course dashboard card.
@freezed
class CourseDashboardModel with _$CourseDashboardModel {
  const factory CourseDashboardModel({
    required CourseModel course,
    @Default(0) int studentCount,
    @Default(0) int openExamCount,

    /// Mean `stats.finalAverage` of the course students, `null` without stats.
    double? averageFinal,
    @Default(<ExamResultModel>[]) List<ExamResultModel> latestResults,
  }) = _CourseDashboardModel;
}

/// Everything shown on a student's detail screen.
@freezed
class StudentDetailModel with _$StudentDetailModel {
  const factory StudentDetailModel({
    required UserAccountModel student,
    StudentStatsModel? stats,
    @Default(<TesteModel>[]) List<TesteModel> tests,
    @Default(<AttendanceModel>[]) List<AttendanceModel> attendances,
    @Default(<DailypointModel>[]) List<DailypointModel> dailypoints,
  }) = _StudentDetailModel;
}

/// A lesson with its students and their saved records (attendance / daily points).
@freezed
class LessonRosterModel with _$LessonRosterModel {
  const factory LessonRosterModel({
    required LessonModel lesson,
    @Default(<UserAccountModel>[]) List<UserAccountModel> students,

    /// studentId -> saved attendance status.
    @Default(<String, String>{}) Map<String, String> attendances,

    /// studentId -> saved daily point.
    @Default(<String, int>{}) Map<String, int> dailypoints,
  }) = _LessonRosterModel;
}
