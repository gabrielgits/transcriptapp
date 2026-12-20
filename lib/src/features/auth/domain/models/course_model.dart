import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'course_model.freezed.dart';
part 'course_model.g.dart';

/// A course (`courses/{id}` or the public `courseCatalog/{id}`).
///
/// The teacher is denormalised into [teacherName] / [teacherEmail];
/// the public catalogue only carries [name] and [room].
@freezed
class CourseModel with _$CourseModel {
  const factory CourseModel({
    @Default('') String id,
    @Default('') String name,
    @Default('') String room,
    @Default('') String teacherId,
    @Default('') String teacherName,
    @Default('') String teacherEmail,
  }) = _CourseModel;

  factory CourseModel.init() => const CourseModel();

  factory CourseModel.fromJson(Map<String, Object?> json) =>
      _$CourseModelFromJson(json);
}
