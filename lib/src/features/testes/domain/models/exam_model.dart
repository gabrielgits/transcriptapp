import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:transcriptapp/src/shared/models/classe_model.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

part 'exam_model.freezed.dart';
part 'exam_model.g.dart';

/// Denormalised exam snapshot stored inside each test.
@freezed
class ExamModel with _$ExamModel {
  const ExamModel._();

  const factory ExamModel({
    @Default('') String id,
    @Default('') String name,
    @Default('pending') String status,
    /// Duration in minutes.
    @Default(30) int time,
    @Default('') String courseId,
    @Default('') String classeId,
    @Default(ClasseModel()) ClasseModel classe,
    @TimestampConverter() required DateTime createdAt,
  }) = _ExamModel;

  /// The teacher opened the exam: its tests can be started.
  bool get isOpen => status == 'ongoing';

  factory ExamModel.init() => ExamModel(createdAt: DateTime.now());

  factory ExamModel.fromJson(Map<String, Object?> json) =>
      _$ExamModelFromJson(json);
}
