import 'dart:math';

import '../models/exam_question_model.dart';

/// Why a question draft cannot be saved.
enum QuestionDraftError { emptyQuestion, tooFewOptions, tooManyOptions, emptyOption, noCorrectAnswer }

class QuestionDraftException implements Exception {
  const QuestionDraftException(this.error);
  final QuestionDraftError error;

  @override
  String toString() => 'QuestionDraftException(${error.name})';
}

/// An answer option being edited; [id] is `null` until generated.
class OptionDraft {
  const OptionDraft({this.id, required this.text});
  final String? id;
  final String text;
}

/// Builds question documents from the editor input.
abstract final class QuestionBuilder {
  static const minOptions = 2;
  static const maxOptions = 6;

  static const _idChars = 'abcdefghijklmnopqrstuvwxyz0123456789';

  /// Display letter of the option at [index]: 0 -> A, 1 -> B…
  static String lineFor(int index) => String.fromCharCode(0x41 + index);

  /// Random option id (12 lowercase alphanumerics).
  static String generateOptionId([Random? random]) {
    final r = random ?? Random.secure();
    return List.generate(12, (_) => _idChars[r.nextInt(_idChars.length)]).join();
  }

  /// First validation problem of the input, or `null` when valid.
  static QuestionDraftError? validate({
    required String question,
    required List<OptionDraft> options,
    required int? correctIndex,
  }) {
    if (question.trim().isEmpty) return QuestionDraftError.emptyQuestion;
    if (options.length < minOptions) return QuestionDraftError.tooFewOptions;
    if (options.length > maxOptions) return QuestionDraftError.tooManyOptions;
    if (options.any((o) => o.text.trim().isEmpty)) return QuestionDraftError.emptyOption;
    if (correctIndex == null || correctIndex < 0 || correctIndex >= options.length) {
      return QuestionDraftError.noCorrectAnswer;
    }
    return null;
  }

  /// Builds the question: lines A, B, C… in option order, missing option ids
  /// generated, `correctAnswerId` / `correctLine` taken from [correctIndex].
  ///
  /// Throws [QuestionDraftException] when the input is not valid.
  static ExamQuestionModel build({
    required String id,
    required String question,
    required int order,
    required List<OptionDraft> options,
    required int? correctIndex,
    Random? random,
  }) {
    final error = validate(question: question, options: options, correctIndex: correctIndex);
    if (error != null) throw QuestionDraftException(error);

    final used = <String>{};
    final answers = <AnswerOptionModel>[];
    for (var i = 0; i < options.length; i++) {
      var optionId = options[i].id;
      // Keep stable ids for existing options; generate new (unique) ones otherwise.
      while (optionId == null || optionId.isEmpty || used.contains(optionId)) {
        optionId = generateOptionId(random);
      }
      used.add(optionId);
      answers.add(AnswerOptionModel(id: optionId, line: lineFor(i), answer: options[i].text.trim()));
    }
    final correct = answers[correctIndex!];
    return ExamQuestionModel(
      id: id,
      question: question.trim(),
      order: order,
      answers: answers,
      correctAnswerId: correct.id,
      correctLine: correct.line,
    );
  }

  /// Order for a question appended after [existing].
  static int nextOrder(List<ExamQuestionModel> existing) =>
      existing.isEmpty ? 1 : existing.map((q) => q.order).reduce(max) + 1;

  /// Moves the question at [oldIndex] to [newIndex] (as in [List.insert] after
  /// removal) and renumbers `order` 1..n. Returns only questions whose order changed.
  static List<ExamQuestionModel> reorder(List<ExamQuestionModel> questions, int oldIndex, int newIndex) {
    final list = [...questions];
    final moved = list.removeAt(oldIndex);
    list.insert(newIndex.clamp(0, list.length), moved);
    final changed = <ExamQuestionModel>[];
    for (var i = 0; i < list.length; i++) {
      if (list[i].order != i + 1) changed.add(list[i].copyWith(order: i + 1));
    }
    return changed;
  }
}
