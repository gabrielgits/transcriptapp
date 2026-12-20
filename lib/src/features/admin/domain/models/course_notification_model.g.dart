// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CourseNotificationModelImpl _$$CourseNotificationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CourseNotificationModelImpl(
      id: json['id'] as String? ?? '',
      studentId: json['studentId'] as String? ?? '',
      courseId: json['courseId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      text: json['text'] as String? ?? '',
      state: json['state'] as String? ?? 'new',
      type: json['type'] as String? ?? '',
      date: const NullableTimestampConverter().fromJson(json['date']),
    );

Map<String, dynamic> _$$CourseNotificationModelImplToJson(
        _$CourseNotificationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'title': instance.title,
      'text': instance.text,
      'state': instance.state,
      'type': instance.type,
      'date': const NullableTimestampConverter().toJson(instance.date),
    };
