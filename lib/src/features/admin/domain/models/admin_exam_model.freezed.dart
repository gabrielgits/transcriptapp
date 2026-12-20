// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_exam_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdminExamModel _$AdminExamModelFromJson(Map<String, dynamic> json) {
  return _AdminExamModel.fromJson(json);
}

/// @nodoc
mixin _$AdminExamModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// 'pending' | 'ongoing' | 'finished'
  String get status => throw _privateConstructorUsedError;

  /// Duration in minutes (1–600).
  int get time => throw _privateConstructorUsedError;
  bool get excludeFromAverage => throw _privateConstructorUsedError;
  String get courseId => throw _privateConstructorUsedError;
  String get classeId => throw _privateConstructorUsedError;
  ClasseModel get classe => throw _privateConstructorUsedError;
  @NullableTimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdminExamModelCopyWith<AdminExamModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminExamModelCopyWith<$Res> {
  factory $AdminExamModelCopyWith(
          AdminExamModel value, $Res Function(AdminExamModel) then) =
      _$AdminExamModelCopyWithImpl<$Res, AdminExamModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String status,
      int time,
      bool excludeFromAverage,
      String courseId,
      String classeId,
      ClasseModel classe,
      @NullableTimestampConverter() DateTime? createdAt});

  $ClasseModelCopyWith<$Res> get classe;
}

/// @nodoc
class _$AdminExamModelCopyWithImpl<$Res, $Val extends AdminExamModel>
    implements $AdminExamModelCopyWith<$Res> {
  _$AdminExamModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? status = null,
    Object? time = null,
    Object? excludeFromAverage = null,
    Object? courseId = null,
    Object? classeId = null,
    Object? classe = null,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as int,
      excludeFromAverage: null == excludeFromAverage
          ? _value.excludeFromAverage
          : excludeFromAverage // ignore: cast_nullable_to_non_nullable
              as bool,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      classeId: null == classeId
          ? _value.classeId
          : classeId // ignore: cast_nullable_to_non_nullable
              as String,
      classe: null == classe
          ? _value.classe
          : classe // ignore: cast_nullable_to_non_nullable
              as ClasseModel,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ClasseModelCopyWith<$Res> get classe {
    return $ClasseModelCopyWith<$Res>(_value.classe, (value) {
      return _then(_value.copyWith(classe: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdminExamModelImplCopyWith<$Res>
    implements $AdminExamModelCopyWith<$Res> {
  factory _$$AdminExamModelImplCopyWith(_$AdminExamModelImpl value,
          $Res Function(_$AdminExamModelImpl) then) =
      __$$AdminExamModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String status,
      int time,
      bool excludeFromAverage,
      String courseId,
      String classeId,
      ClasseModel classe,
      @NullableTimestampConverter() DateTime? createdAt});

  @override
  $ClasseModelCopyWith<$Res> get classe;
}

/// @nodoc
class __$$AdminExamModelImplCopyWithImpl<$Res>
    extends _$AdminExamModelCopyWithImpl<$Res, _$AdminExamModelImpl>
    implements _$$AdminExamModelImplCopyWith<$Res> {
  __$$AdminExamModelImplCopyWithImpl(
      _$AdminExamModelImpl _value, $Res Function(_$AdminExamModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? status = null,
    Object? time = null,
    Object? excludeFromAverage = null,
    Object? courseId = null,
    Object? classeId = null,
    Object? classe = null,
    Object? createdAt = freezed,
  }) {
    return _then(_$AdminExamModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as int,
      excludeFromAverage: null == excludeFromAverage
          ? _value.excludeFromAverage
          : excludeFromAverage // ignore: cast_nullable_to_non_nullable
              as bool,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      classeId: null == classeId
          ? _value.classeId
          : classeId // ignore: cast_nullable_to_non_nullable
              as String,
      classe: null == classe
          ? _value.classe
          : classe // ignore: cast_nullable_to_non_nullable
              as ClasseModel,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminExamModelImpl extends _AdminExamModel
    with DiagnosticableTreeMixin {
  const _$AdminExamModelImpl(
      {this.id = '',
      this.name = '',
      this.status = ExamStatus.pending,
      this.time = 30,
      this.excludeFromAverage = false,
      this.courseId = '',
      this.classeId = '',
      this.classe = const ClasseModel(),
      @NullableTimestampConverter() this.createdAt})
      : super._();

  factory _$AdminExamModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminExamModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String name;

  /// 'pending' | 'ongoing' | 'finished'
  @override
  @JsonKey()
  final String status;

  /// Duration in minutes (1–600).
  @override
  @JsonKey()
  final int time;
  @override
  @JsonKey()
  final bool excludeFromAverage;
  @override
  @JsonKey()
  final String courseId;
  @override
  @JsonKey()
  final String classeId;
  @override
  @JsonKey()
  final ClasseModel classe;
  @override
  @NullableTimestampConverter()
  final DateTime? createdAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AdminExamModel(id: $id, name: $name, status: $status, time: $time, excludeFromAverage: $excludeFromAverage, courseId: $courseId, classeId: $classeId, classe: $classe, createdAt: $createdAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AdminExamModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('time', time))
      ..add(DiagnosticsProperty('excludeFromAverage', excludeFromAverage))
      ..add(DiagnosticsProperty('courseId', courseId))
      ..add(DiagnosticsProperty('classeId', classeId))
      ..add(DiagnosticsProperty('classe', classe))
      ..add(DiagnosticsProperty('createdAt', createdAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminExamModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.excludeFromAverage, excludeFromAverage) ||
                other.excludeFromAverage == excludeFromAverage) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.classeId, classeId) ||
                other.classeId == classeId) &&
            (identical(other.classe, classe) || other.classe == classe) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, status, time,
      excludeFromAverage, courseId, classeId, classe, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminExamModelImplCopyWith<_$AdminExamModelImpl> get copyWith =>
      __$$AdminExamModelImplCopyWithImpl<_$AdminExamModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminExamModelImplToJson(
      this,
    );
  }
}

abstract class _AdminExamModel extends AdminExamModel {
  const factory _AdminExamModel(
          {final String id,
          final String name,
          final String status,
          final int time,
          final bool excludeFromAverage,
          final String courseId,
          final String classeId,
          final ClasseModel classe,
          @NullableTimestampConverter() final DateTime? createdAt}) =
      _$AdminExamModelImpl;
  const _AdminExamModel._() : super._();

  factory _AdminExamModel.fromJson(Map<String, dynamic> json) =
      _$AdminExamModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override

  /// 'pending' | 'ongoing' | 'finished'
  String get status;
  @override

  /// Duration in minutes (1–600).
  int get time;
  @override
  bool get excludeFromAverage;
  @override
  String get courseId;
  @override
  String get classeId;
  @override
  ClasseModel get classe;
  @override
  @NullableTimestampConverter()
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$AdminExamModelImplCopyWith<_$AdminExamModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
