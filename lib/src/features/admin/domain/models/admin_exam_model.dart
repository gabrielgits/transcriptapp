import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:transcriptapp/src/shared/models/classe_model.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

import '../logic/exam_status.dart';

part 'admin_exam_model.freezed.dart';
part 'admin_exam_model.g.dart';

/// An exam document (`exams/{id}`) as managed by staff.
@freezed
class AdminExamModel with _$AdminExamModel {
  const AdminExamModel._();

  const factory AdminExamModel({
    @Default('') String id,
    @Default('') String name,

    /// 'pending' | 'ongoing' | 'finished'
    @Default(ExamStatus.pending) String status,

    /// Duration in minutes (1–600).
    @Default(30) int time,
    @Default(false) bool excludeFromAverage,
    @Default('') String courseId,
    @Default('') String classeId,
    @Default(ClasseModel()) ClasseModel classe,
    @NullableTimestampConverter() DateTime? createdAt,
  }) = _AdminExamModel;

  bool get isPending => status == ExamStatus.pending;
  bool get isOngoing => status == ExamStatus.ongoing;
  bool get isFinished => status == ExamStatus.finished;

  /// Questions can only be edited before students can start the exam.
  bool get questionsLocked => !isPending;

  factory AdminExamModel.fromJson(Map<String, Object?> json) => _$AdminExamModelFromJson(json);
}
