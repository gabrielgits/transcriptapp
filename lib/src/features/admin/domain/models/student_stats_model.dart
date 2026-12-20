import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

part 'student_stats_model.freezed.dart';
part 'student_stats_model.g.dart';

/// Final score breakdown (`stats/{studentId}`, maintained by Cloud Functions).
@freezed
class StudentStatsModel with _$StudentStatsModel {
  const factory StudentStatsModel({
    @Default('') String id,
    @Default('') String studentId,
    @Default('') String courseId,
    @Default(0) double testesAverage,
    @Default(0) double testesReportAverage,
    @Default(0) double attendancesPercent,
    @Default(0) int attendancesCountAll,
    @Default(0) int attendancesCountPresent,
    @Default(0) int attendancesCountAbsent,
    @Default(0) double dailypointsAverage,
    @Default(0) double dailypointsAverageFinal,
    @Default(0) int dailypointsCountAll,
    @Default(0) double finalAverage,
    @NullableTimestampConverter() DateTime? updatedAt,
  }) = _StudentStatsModel;

  factory StudentStatsModel.fromJson(Map<String, Object?> json) => _$StudentStatsModelFromJson(json);
}
