// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationModelImpl _$$NotificationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationModelImpl(
      id: json['id'] as String? ?? '',
      studentId: json['studentId'] as String? ?? '',
      date: const TimestampConverter().fromJson(json['date']),
      title: json['title'] as String? ?? '',
      text: json['text'] as String? ?? '',
      state: json['state'] as String? ?? 'new',
      type: json['type'] as String? ?? '',
    );

Map<String, dynamic> _$$NotificationModelImplToJson(
        _$NotificationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentId': instance.studentId,
      'date': const TimestampConverter().toJson(instance.date),
      'title': instance.title,
      'text': instance.text,
      'state': instance.state,
      'type': instance.type,
    };
