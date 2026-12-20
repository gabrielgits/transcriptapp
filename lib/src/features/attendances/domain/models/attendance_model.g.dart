// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceModelImpl _$$AttendanceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AttendanceModelImpl(
      id: json['id'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      studentId: json['studentId'] as String? ?? '',
      courseId: json['courseId'] as String? ?? '',
      classeId: json['classeId'] as String? ?? '',
      classe: json['classe'] == null
          ? const ClasseModel()
          : ClasseModel.fromJson(json['classe'] as Map<String, dynamic>),
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$$AttendanceModelImplToJson(
        _$AttendanceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'classeId': instance.classeId,
      'classe': instance.classe,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };
