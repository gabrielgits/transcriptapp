import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'student_score_model.freezed.dart';
part 'student_score_model.g.dart';

/// Final score summary, read from `stats/{studentId}`.
@freezed
class StudentScoreModel with _$StudentScoreModel {
  const factory StudentScoreModel({
    @Default(0) double testesAverage,
    @Default(0) double attendancesPercent,
    @Default(0) double dailypointsAverageFinal,
    @Default(0) double finalAverage,
  }) = _StudentScoreModel;

  factory StudentScoreModel.init() => const StudentScoreModel();

  factory StudentScoreModel.fromJson(Map<String, Object?> json) =>
      _$StudentScoreModelFromJson(json);
}
