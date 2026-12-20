import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'attendance_report_model.freezed.dart';

/// Attendance summary, read from `stats/{studentId}`.
@freezed
class AttendanceReportModel with _$AttendanceReportModel {
  const factory AttendanceReportModel({
    @Default(0) double percent,
    @Default(0) int countAll,
    @Default(0) int countPresent,
    @Default(0) int countAbsent,
  }) = _AttendanceReportModel;

  factory AttendanceReportModel.init() => const AttendanceReportModel();

  factory AttendanceReportModel.fromStats(Map<String, dynamic> stats) =>
      AttendanceReportModel(
        percent: (stats['attendancesPercent'] as num? ?? 0).toDouble(),
        countAll: (stats['attendancesCountAll'] as num? ?? 0).toInt(),
        countPresent: (stats['attendancesCountPresent'] as num? ?? 0).toInt(),
        countAbsent: (stats['attendancesCountAbsent'] as num? ?? 0).toInt(),
      );
}
