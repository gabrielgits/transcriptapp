import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import 'answer_model.dart';
import 'answered_question_model.dart';

part 'student_answer_model.freezed.dart';
part 'student_answer_model.g.dart';

/// A corrected answer (`tests/{testeId}/answers/{questionId}`).
@freezed
class StudentAnswerModel with _$StudentAnswerModel {
  const StudentAnswerModel._();

  const factory StudentAnswerModel({
    @Default('') String id,
    @Default('') String studentId,
    @Default('') String testeId,
    @Default('') String answerId,
    @Default(false) bool correct,
    @Default(AnsweredQuestionModel()) AnsweredQuestionModel question,
    AnswerModel? answer,
  }) = _StudentAnswerModel;

  /// The correct option, when the snapshot carries the answer key.
  AnswerModel? get correctAnswer {
    final key = question.correctAnswerId;
    if (key == null) return null;
    for (final a in question.answers) {
      if (a.id == key) return a;
    }
    return null;
  }

  factory StudentAnswerModel.fromJson(Map<String, Object?> json) =>
      _$StudentAnswerModelFromJson(json);
}
