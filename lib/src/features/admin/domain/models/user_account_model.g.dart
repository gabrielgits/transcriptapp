// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserAccountModelImpl _$$UserAccountModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserAccountModelImpl(
      id: json['id'] as String? ?? '',
      role: json['role'] as String? ?? 'student',
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      email: json['email'] as String? ?? '',
      photo: json['photo'] as String? ?? '',
      status: json['status'] as String? ?? 'active',
      courseId: json['courseId'] as String? ?? '',
      createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$$UserAccountModelImplToJson(
        _$UserAccountModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'photo': instance.photo,
      'status': instance.status,
      'courseId': instance.courseId,
      'createdAt':
          const NullableTimestampConverter().toJson(instance.createdAt),
    };
