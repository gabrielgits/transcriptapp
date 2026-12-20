// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dailypoint_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DailypointModelImpl _$$DailypointModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DailypointModelImpl(
      id: json['id'] as String? ?? '',
      point: (json['point'] as num?)?.toInt() ?? 0,
      studentId: json['studentId'] as String? ?? '',
      courseId: json['courseId'] as String? ?? '',
      classeId: json['classeId'] as String? ?? '',
      classe: json['classe'] == null
          ? const ClasseModel()
          : ClasseModel.fromJson(json['classe'] as Map<String, dynamic>),
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$$DailypointModelImplToJson(
        _$DailypointModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'point': instance.point,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'classeId': instance.classeId,
      'classe': instance.classe,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };
