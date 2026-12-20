import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:transcriptapp/src/shared/models/classe_model.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

part 'dailypoint_model.freezed.dart';
part 'dailypoint_model.g.dart';

@freezed
class DailypointModel with _$DailypointModel {
  const factory DailypointModel({
    @Default('') String id,
    @Default(0) int point,
    @Default('') String studentId,
    @Default('') String courseId,
    @Default('') String classeId,
    @Default(ClasseModel()) ClasseModel classe,
    @TimestampConverter() required DateTime createdAt,
  }) = _DailypointModel;

  factory DailypointModel.init() => DailypointModel(createdAt: DateTime.now());

  factory DailypointModel.fromJson(Map<String, Object?> json) =>
      _$DailypointModelFromJson(json);
}
