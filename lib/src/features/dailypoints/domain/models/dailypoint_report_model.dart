import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'dailypoint_report_model.freezed.dart';

/// Daily-point summary, read from `stats/{studentId}`.
@freezed
class DailypointReportModel with _$DailypointReportModel {
  const factory DailypointReportModel({
    @Default(0) int countAll,
    @Default(0) double average,
  }) = _DailypointReportModel;

  factory DailypointReportModel.init() => const DailypointReportModel();

  factory DailypointReportModel.fromStats(Map<String, dynamic> stats) =>
      DailypointReportModel(
        countAll: (stats['dailypointsCountAll'] as num? ?? 0).toInt(),
        average: (stats['dailypointsAverage'] as num? ?? 0).toDouble(),
      );
}
