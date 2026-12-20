import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'answer_model.freezed.dart';
part 'answer_model.g.dart';

@freezed
class AnswerModel with _$AnswerModel {
  const factory AnswerModel({
    @Default('') String id,
    @Default('') String line,
    @Default('') String answer,
    @Default('') String questionId,
  }) = _AnswerModel;

  factory AnswerModel.init() => const AnswerModel();

  factory AnswerModel.fromJson(Map<String, Object?> json) =>
      _$AnswerModelFromJson(json);
}
