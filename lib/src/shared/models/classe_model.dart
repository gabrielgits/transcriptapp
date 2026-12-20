import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'classe_model.freezed.dart';
part 'classe_model.g.dart';

/// Denormalised lesson snapshot (`classe{id, summary, courseId}`).
@freezed
class ClasseModel with _$ClasseModel {
  const factory ClasseModel({
    @Default('') String id,
    @Default('') String summary,
    @Default('') String courseId,
  }) = _ClasseModel;

  factory ClasseModel.init() => const ClasseModel();

  factory ClasseModel.fromJson(Map<String, Object?> json) =>
      _$ClasseModelFromJson(json);
}
