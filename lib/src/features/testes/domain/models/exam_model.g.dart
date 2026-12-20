// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExamModelImpl _$$ExamModelImplFromJson(Map<String, dynamic> json) =>
    _$ExamModelImpl(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      time: (json['time'] as num?)?.toInt() ?? 30,
      courseId: json['courseId'] as String? ?? '',
      classeId: json['classeId'] as String? ?? '',
      classe: json['classe'] == null
          ? const ClasseModel()
          : ClasseModel.fromJson(json['classe'] as Map<String, dynamic>),
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$$ExamModelImplToJson(_$ExamModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': instance.status,
      'time': instance.time,
      'courseId': instance.courseId,
      'classeId': instance.classeId,
      'classe': instance.classe,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };
