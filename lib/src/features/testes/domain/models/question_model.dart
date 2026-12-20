import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import 'answer_model.dart';

part 'question_model.freezed.dart';
part 'question_model.g.dart';

/// A question as handed to the student by the `startTest` function.
/// It intentionally carries no answer key.
@freezed
class QuestionModel with _$QuestionModel {
  const factory QuestionModel({
    @Default('') String id,
    @Default('') String question,
    @Default('') String examId,
    @Default(0) int order,
    @Default(<AnswerModel>[]) List<AnswerModel> answers,
  }) = _QuestionModel;

  factory QuestionModel.init() => const QuestionModel();

  factory QuestionModel.fromJson(Map<String, Object?> json) =>
      _$QuestionModelFromJson(json);
}
