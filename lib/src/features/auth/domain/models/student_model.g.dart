// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentModelImpl _$$StudentModelImplFromJson(Map<String, dynamic> json) =>
    _$StudentModelImpl(
      id: json['id'] as String? ?? '',
      role: json['role'] as String? ?? 'student',
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String? ?? '',
      photo: json['photo'] as String? ?? '',
      status: json['status'] as String? ?? 'active',
      courseId: json['courseId'] as String? ?? '',
      course: json['course'] == null
          ? const CourseModel()
          : CourseModel.fromJson(json['course'] as Map<String, dynamic>),
      createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$$StudentModelImplToJson(_$StudentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'photo': instance.photo,
      'status': instance.status,
      'courseId': instance.courseId,
      'course': instance.course,
      'createdAt':
          const NullableTimestampConverter().toJson(instance.createdAt),
    };
