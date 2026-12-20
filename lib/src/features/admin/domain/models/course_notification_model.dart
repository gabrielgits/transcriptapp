import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

part 'course_notification_model.freezed.dart';
part 'course_notification_model.g.dart';

/// A notification sent to a student of a course (`notifications/{id}`).
@freezed
class CourseNotificationModel with _$CourseNotificationModel {
  const CourseNotificationModel._();

  const factory CourseNotificationModel({
    @Default('') String id,
    @Default('') String studentId,
    @Default('') String courseId,
    @Default('') String title,
    @Default('') String text,

    /// 'new' | 'read'
    @Default('new') String state,
    @Default('') String type,
    @NullableTimestampConverter() DateTime? date,
  }) = _CourseNotificationModel;

  bool get isRead => state == 'read';

  factory CourseNotificationModel.fromJson(Map<String, Object?> json) => _$CourseNotificationModelFromJson(json);
}
