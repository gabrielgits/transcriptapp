// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_exam_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminExamModelImpl _$$AdminExamModelImplFromJson(Map<String, dynamic> json) =>
    _$AdminExamModelImpl(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      status: json['status'] as String? ?? ExamStatus.pending,
      time: (json['time'] as num?)?.toInt() ?? 30,
      excludeFromAverage: json['excludeFromAverage'] as bool? ?? false,
      courseId: json['courseId'] as String? ?? '',
      classeId: json['classeId'] as String? ?? '',
      classe: json['classe'] == null
          ? const ClasseModel()
          : ClasseModel.fromJson(json['classe'] as Map<String, dynamic>),
      createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$$AdminExamModelImplToJson(
        _$AdminExamModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': instance.status,
      'time': instance.time,
      'excludeFromAverage': instance.excludeFromAverage,
      'courseId': instance.courseId,
      'classeId': instance.classeId,
      'classe': instance.classe,
      'createdAt':
          const NullableTimestampConverter().toJson(instance.createdAt),
    };
