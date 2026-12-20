import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

part 'user_account_model.freezed.dart';
part 'user_account_model.g.dart';

/// Any account managed from the admin area (`users/{uid}`).
@freezed
class UserAccountModel with _$UserAccountModel {
  const UserAccountModel._();

  const factory UserAccountModel({
    @Default('') String id,

    /// 'student' | 'teacher' | 'admin'
    @Default('student') String role,
    @Default('') String name,
    @Default('') String phone,
    @Default('') String email,
    @Default('') String photo,

    /// 'active' | 'inactive'
    @Default('active') String status,
    @Default('') String courseId,
    @NullableTimestampConverter() DateTime? createdAt,
  }) = _UserAccountModel;

  bool get isActive => status == 'active';
  bool get isAdmin => role == 'admin';
  bool get isTeacher => role == 'teacher';
  bool get isStudent => role == 'student';

  /// What the user types to sign in: e-mail for staff, phone for students.
  String get login => email.isNotEmpty ? email : phone;

  factory UserAccountModel.fromJson(Map<String, Object?> json) => _$UserAccountModelFromJson(json);
}
