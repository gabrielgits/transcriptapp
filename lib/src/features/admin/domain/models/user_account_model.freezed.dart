// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_account_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserAccountModel _$UserAccountModelFromJson(Map<String, dynamic> json) {
  return _UserAccountModel.fromJson(json);
}

/// @nodoc
mixin _$UserAccountModel {
  String get id => throw _privateConstructorUsedError;

  /// 'student' | 'teacher' | 'admin'
  String get role => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get photo => throw _privateConstructorUsedError;

  /// 'active' | 'inactive'
  String get status => throw _privateConstructorUsedError;
  String get courseId => throw _privateConstructorUsedError;
  @NullableTimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserAccountModelCopyWith<UserAccountModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAccountModelCopyWith<$Res> {
  factory $UserAccountModelCopyWith(
          UserAccountModel value, $Res Function(UserAccountModel) then) =
      _$UserAccountModelCopyWithImpl<$Res, UserAccountModel>;
  @useResult
  $Res call(
      {String id,
      String role,
      String name,
      String phone,
      String email,
      String photo,
      String status,
      String courseId,
      @NullableTimestampConverter() DateTime? createdAt});
}

/// @nodoc
class _$UserAccountModelCopyWithImpl<$Res, $Val extends UserAccountModel>
    implements $UserAccountModelCopyWith<$Res> {
  _$UserAccountModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? role = null,
    Object? name = null,
    Object? phone = null,
    Object? email = null,
    Object? photo = null,
    Object? status = null,
    Object? courseId = null,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      photo: null == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserAccountModelImplCopyWith<$Res>
    implements $UserAccountModelCopyWith<$Res> {
  factory _$$UserAccountModelImplCopyWith(_$UserAccountModelImpl value,
          $Res Function(_$UserAccountModelImpl) then) =
      __$$UserAccountModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String role,
      String name,
      String phone,
      String email,
      String photo,
      String status,
      String courseId,
      @NullableTimestampConverter() DateTime? createdAt});
}

/// @nodoc
class __$$UserAccountModelImplCopyWithImpl<$Res>
    extends _$UserAccountModelCopyWithImpl<$Res, _$UserAccountModelImpl>
    implements _$$UserAccountModelImplCopyWith<$Res> {
  __$$UserAccountModelImplCopyWithImpl(_$UserAccountModelImpl _value,
      $Res Function(_$UserAccountModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? role = null,
    Object? name = null,
    Object? phone = null,
    Object? email = null,
    Object? photo = null,
    Object? status = null,
    Object? courseId = null,
    Object? createdAt = freezed,
  }) {
    return _then(_$UserAccountModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      photo: null == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserAccountModelImpl extends _UserAccountModel
    with DiagnosticableTreeMixin {
  const _$UserAccountModelImpl(
      {this.id = '',
      this.role = 'student',
      this.name = '',
      this.phone = '',
      this.email = '',
      this.photo = '',
      this.status = 'active',
      this.courseId = '',
      @NullableTimestampConverter() this.createdAt})
      : super._();

  factory _$UserAccountModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAccountModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;

  /// 'student' | 'teacher' | 'admin'
  @override
  @JsonKey()
  final String role;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String phone;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String photo;

  /// 'active' | 'inactive'
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String courseId;
  @override
  @NullableTimestampConverter()
  final DateTime? createdAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UserAccountModel(id: $id, role: $role, name: $name, phone: $phone, email: $email, photo: $photo, status: $status, courseId: $courseId, createdAt: $createdAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'UserAccountModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('role', role))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('phone', phone))
      ..add(DiagnosticsProperty('email', email))
      ..add(DiagnosticsProperty('photo', photo))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('courseId', courseId))
      ..add(DiagnosticsProperty('createdAt', createdAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAccountModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, role, name, phone, email,
      photo, status, courseId, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAccountModelImplCopyWith<_$UserAccountModelImpl> get copyWith =>
      __$$UserAccountModelImplCopyWithImpl<_$UserAccountModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAccountModelImplToJson(
      this,
    );
  }
}

abstract class _UserAccountModel extends UserAccountModel {
  const factory _UserAccountModel(
          {final String id,
          final String role,
          final String name,
          final String phone,
          final String email,
          final String photo,
          final String status,
          final String courseId,
          @NullableTimestampConverter() final DateTime? createdAt}) =
      _$UserAccountModelImpl;
  const _UserAccountModel._() : super._();

  factory _UserAccountModel.fromJson(Map<String, dynamic> json) =
      _$UserAccountModelImpl.fromJson;

  @override
  String get id;
  @override

  /// 'student' | 'teacher' | 'admin'
  String get role;
  @override
  String get name;
  @override
  String get phone;
  @override
  String get email;
  @override
  String get photo;
  @override

  /// 'active' | 'inactive'
  String get status;
  @override
  String get courseId;
  @override
  @NullableTimestampConverter()
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$UserAccountModelImplCopyWith<_$UserAccountModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
