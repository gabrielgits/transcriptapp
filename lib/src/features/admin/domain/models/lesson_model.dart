import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:transcriptapp/src/shared/models/classe_model.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

part 'lesson_model.freezed.dart';
part 'lesson_model.g.dart';

/// A lesson of a course (`classes/{id}`).
@freezed
class LessonModel with _$LessonModel {
  const LessonModel._();

  const factory LessonModel({
    @Default('') String id,
    @Default('') String summary,
    @Default('') String courseId,
    @TimestampConverter() required DateTime date,
  }) = _LessonModel;

  /// Denormalised snapshot stored in attendances, daily points and exams.
  ClasseModel get classe => ClasseModel(id: id, summary: summary, courseId: courseId);

  /// `classe{id, summary, courseId}` map as written to Firestore.
  Map<String, dynamic> get classeMap => {'id': id, 'summary': summary, 'courseId': courseId};

  factory LessonModel.fromJson(Map<String, Object?> json) => _$LessonModelFromJson(json);
}
