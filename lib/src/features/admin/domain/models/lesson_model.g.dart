// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LessonModelImpl _$$LessonModelImplFromJson(Map<String, dynamic> json) => _$LessonModelImpl(
      id: json['id'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      courseId: json['courseId'] as String? ?? '',
      date: const TimestampConverter().fromJson(json['date']),
    );

Map<String, dynamic> _$$LessonModelImplToJson(_$LessonModelImpl instance) => <String, dynamic>{
      'id': instance.id,
      'summary': instance.summary,
      'courseId': instance.courseId,
      'date': const TimestampConverter().toJson(instance.date),
    };
