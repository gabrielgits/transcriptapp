import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

import 'course_model.dart';

part 'student_model.freezed.dart';
part 'student_model.g.dart';

/// Signed-in user profile (`users/{uid}`), with its course attached.
@freezed
class StudentModel with _$StudentModel {
  const StudentModel._();

  const factory StudentModel({
    @Default('') String id,
    @Default('student') String role,
    @Default('') String name,
    @Default('') String phone,
    @Default('') String email,
    @Default('') String photo,
    @Default('active') String status,
    @Default('') String courseId,
    @Default(CourseModel()) CourseModel course,
    @NullableTimestampConverter() DateTime? createdAt,
  }) = _StudentModel;

  factory StudentModel.init() => const StudentModel();

  /// Teachers and admins use the (separate) admin area.
  bool get isStaff => role == 'teacher' || role == 'admin';

  factory StudentModel.fromJson(Map<String, dynamic> json) =>
      _$StudentModelFromJson(json);
}
