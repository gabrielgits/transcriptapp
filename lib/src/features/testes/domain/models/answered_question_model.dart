import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import 'answer_model.dart';

part 'answered_question_model.freezed.dart';
part 'answered_question_model.g.dart';

/// Question snapshot stored with a corrected answer (`tests/{id}/answers`).
/// Only here is the answer key exposed, and only once the exam is closed.
@freezed
class AnsweredQuestionModel with _$AnsweredQuestionModel {
  const factory AnsweredQuestionModel({
    @Default('') String id,
    @Default('') String question,
    @Default('') String examId,
    @Default(<AnswerModel>[]) List<AnswerModel> answers,
    String? correctAnswerId,
    String? correctLine,
  }) = _AnsweredQuestionModel;

  factory AnsweredQuestionModel.fromJson(Map<String, Object?> json) =>
      _$AnsweredQuestionModelFromJson(json);
}
