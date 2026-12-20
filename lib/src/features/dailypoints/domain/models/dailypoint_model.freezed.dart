// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dailypoint_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DailypointModel _$DailypointModelFromJson(Map<String, dynamic> json) {
  return _DailypointModel.fromJson(json);
}

/// @nodoc
mixin _$DailypointModel {
  String get id => throw _privateConstructorUsedError;
  int get point => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  String get courseId => throw _privateConstructorUsedError;
  String get classeId => throw _privateConstructorUsedError;
  ClasseModel get classe => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DailypointModelCopyWith<DailypointModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailypointModelCopyWith<$Res> {
  factory $DailypointModelCopyWith(
          DailypointModel value, $Res Function(DailypointModel) then) =
      _$DailypointModelCopyWithImpl<$Res, DailypointModel>;
  @useResult
  $Res call(
      {String id,
      int point,
      String studentId,
      String courseId,
      String classeId,
      ClasseModel classe,
      @TimestampConverter() DateTime createdAt});

  $ClasseModelCopyWith<$Res> get classe;
}

/// @nodoc
class _$DailypointModelCopyWithImpl<$Res, $Val extends DailypointModel>
    implements $DailypointModelCopyWith<$Res> {
  _$DailypointModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? point = null,
    Object? studentId = null,
    Object? courseId = null,
    Object? classeId = null,
    Object? classe = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      point: null == point
          ? _value.point
          : point // ignore: cast_nullable_to_non_nullable
              as int,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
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
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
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
abstract class _$$DailypointModelImplCopyWith<$Res>
    implements $DailypointModelCopyWith<$Res> {
  factory _$$DailypointModelImplCopyWith(_$DailypointModelImpl value,
          $Res Function(_$DailypointModelImpl) then) =
      __$$DailypointModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      int point,
      String studentId,
      String courseId,
      String classeId,
      ClasseModel classe,
      @TimestampConverter() DateTime createdAt});

  @override
  $ClasseModelCopyWith<$Res> get classe;
}

/// @nodoc
class __$$DailypointModelImplCopyWithImpl<$Res>
    extends _$DailypointModelCopyWithImpl<$Res, _$DailypointModelImpl>
    implements _$$DailypointModelImplCopyWith<$Res> {
  __$$DailypointModelImplCopyWithImpl(
      _$DailypointModelImpl _value, $Res Function(_$DailypointModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? point = null,
    Object? studentId = null,
    Object? courseId = null,
    Object? classeId = null,
    Object? classe = null,
    Object? createdAt = null,
  }) {
    return _then(_$DailypointModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      point: null == point
          ? _value.point
          : point // ignore: cast_nullable_to_non_nullable
              as int,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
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
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DailypointModelImpl
    with DiagnosticableTreeMixin
    implements _DailypointModel {
  const _$DailypointModelImpl(
      {this.id = '',
      this.point = 0,
      this.studentId = '',
      this.courseId = '',
      this.classeId = '',
      this.classe = const ClasseModel(),
      @TimestampConverter() required this.createdAt});

  factory _$DailypointModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailypointModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final int point;
  @override
  @JsonKey()
  final String studentId;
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
  @TimestampConverter()
  final DateTime createdAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DailypointModel(id: $id, point: $point, studentId: $studentId, courseId: $courseId, classeId: $classeId, classe: $classe, createdAt: $createdAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DailypointModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('point', point))
      ..add(DiagnosticsProperty('studentId', studentId))
      ..add(DiagnosticsProperty('courseId', courseId))
      ..add(DiagnosticsProperty('classeId', classeId))
      ..add(DiagnosticsProperty('classe', classe))
      ..add(DiagnosticsProperty('createdAt', createdAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailypointModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.point, point) || other.point == point) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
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
  int get hashCode => Object.hash(
      runtimeType, id, point, studentId, courseId, classeId, classe, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DailypointModelImplCopyWith<_$DailypointModelImpl> get copyWith =>
      __$$DailypointModelImplCopyWithImpl<_$DailypointModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailypointModelImplToJson(
      this,
    );
  }
}

abstract class _DailypointModel implements DailypointModel {
  const factory _DailypointModel(
          {final String id,
          final int point,
          final String studentId,
          final String courseId,
          final String classeId,
          final ClasseModel classe,
          @TimestampConverter() required final DateTime createdAt}) =
      _$DailypointModelImpl;

  factory _DailypointModel.fromJson(Map<String, dynamic> json) =
      _$DailypointModelImpl.fromJson;

  @override
  String get id;
  @override
  int get point;
  @override
  String get studentId;
  @override
  String get courseId;
  @override
  String get classeId;
  @override
  ClasseModel get classe;
  @override
  @TimestampConverter()
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$DailypointModelImplCopyWith<_$DailypointModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
