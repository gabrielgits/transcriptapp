import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_question_model.freezed.dart';
part 'exam_question_model.g.dart';

/// One answer option of a question (`{id, line, answer}`).
@freezed
class AnswerOptionModel with _$AnswerOptionModel {
  const factory AnswerOptionModel({
    @Default('') String id,

    /// Display letter: A, B, C…
    @Default('') String line,
    @Default('') String answer,
  }) = _AnswerOptionModel;

  factory AnswerOptionModel.fromJson(Map<String, Object?> json) => _$AnswerOptionModelFromJson(json);
}

/// A question with its answer key (`exams/{examId}/questions/{id}`, staff only).
@freezed
class ExamQuestionModel with _$ExamQuestionModel {
  const ExamQuestionModel._();

  const factory ExamQuestionModel({
    @Default('') String id,
    @Default('') String question,
    @Default(0) int order,
    @Default(<AnswerOptionModel>[]) List<AnswerOptionModel> answers,
    @Default('') String correctAnswerId,
    @Default('') String correctLine,
  }) = _ExamQuestionModel;

  int get correctIndex => answers.indexWhere((a) => a.id == correctAnswerId);

  /// Firestore document body (the id is the document id).
  Map<String, dynamic> toFirestore() => {
        'question': question,
        'order': order,
        'answers': [
          for (final a in answers) {'id': a.id, 'line': a.line, 'answer': a.answer},
        ],
        'correctAnswerId': correctAnswerId,
        'correctLine': correctLine,
      };

  factory ExamQuestionModel.fromJson(Map<String, Object?> json) => _$ExamQuestionModelFromJson(json);
}
