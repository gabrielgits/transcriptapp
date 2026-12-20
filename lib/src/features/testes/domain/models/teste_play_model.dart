import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import 'question_model.dart';

part 'teste_play_model.freezed.dart';

/// Everything the play screen needs once a test was started.
@freezed
class TestePlayModel with _$TestePlayModel {
  const TestePlayModel._();

  const factory TestePlayModel({
    required String testeId,
    required List<QuestionModel> questions,
    required DateTime startedAt,
    /// Exam duration in minutes.
    required int timeMinutes,
  }) = _TestePlayModel;

  DateTime get deadline => startedAt.add(Duration(minutes: timeMinutes));
}
