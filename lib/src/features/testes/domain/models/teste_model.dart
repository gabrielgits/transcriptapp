import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

import 'exam_model.dart';

part 'teste_model.freezed.dart';
part 'teste_model.g.dart';

/// One student's test for an exam (`tests/{examId_studentId}`).
@freezed
class TesteModel with _$TesteModel {
  const TesteModel._();

  const factory TesteModel({
    @Default('') String id,
    /// 'pending' | 'ongoing' | 'finished' | 'missing'
    @Default('pending') String status,
    @Default(0) double score,
    @Default(0) double points,
    @Default('') String examId,
    @Default('') String courseId,
    required ExamModel exam,
    @Default(false) bool excludeFromAverage,
    @Default('') String studentId,
    @Default(0) int correctCount,
    @Default(0) int questionCount,
    /// Set by `submitTest` when the time limit was exceeded.
    @Default(false) bool expired,
    @NullableTimestampConverter() DateTime? startedAt,
    @NullableTimestampConverter() DateTime? finishedAt,
    @TimestampConverter() required DateTime createdAt,
  }) = _TesteModel;

  /// Still waiting to be taken by the student.
  bool get isOpen => status == 'pending' || status == 'ongoing';

  /// Closed by submission or by the exam ending.
  bool get isClosed => status == 'finished' || status == 'missing';

  factory TesteModel.init() =>
      TesteModel(exam: ExamModel.init(), createdAt: DateTime.now());

  factory TesteModel.fromJson(Map<String, Object?> json) =>
      _$TesteModelFromJson(json);
}
