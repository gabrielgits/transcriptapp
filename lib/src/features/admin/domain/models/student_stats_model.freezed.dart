// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_stats_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StudentStatsModel _$StudentStatsModelFromJson(Map<String, dynamic> json) {
  return _StudentStatsModel.fromJson(json);
}

/// @nodoc
mixin _$StudentStatsModel {
  String get id => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  String get courseId => throw _privateConstructorUsedError;
  double get testesAverage => throw _privateConstructorUsedError;
  double get testesReportAverage => throw _privateConstructorUsedError;
  double get attendancesPercent => throw _privateConstructorUsedError;
  int get attendancesCountAll => throw _privateConstructorUsedError;
  int get attendancesCountPresent => throw _privateConstructorUsedError;
  int get attendancesCountAbsent => throw _privateConstructorUsedError;
  double get dailypointsAverage => throw _privateConstructorUsedError;
  double get dailypointsAverageFinal => throw _privateConstructorUsedError;
  int get dailypointsCountAll => throw _privateConstructorUsedError;
  double get finalAverage => throw _privateConstructorUsedError;
  @NullableTimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StudentStatsModelCopyWith<StudentStatsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentStatsModelCopyWith<$Res> {
  factory $StudentStatsModelCopyWith(
          StudentStatsModel value, $Res Function(StudentStatsModel) then) =
      _$StudentStatsModelCopyWithImpl<$Res, StudentStatsModel>;
  @useResult
  $Res call(
      {String id,
      String studentId,
      String courseId,
      double testesAverage,
      double testesReportAverage,
      double attendancesPercent,
      int attendancesCountAll,
      int attendancesCountPresent,
      int attendancesCountAbsent,
      double dailypointsAverage,
      double dailypointsAverageFinal,
      int dailypointsCountAll,
      double finalAverage,
      @NullableTimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$StudentStatsModelCopyWithImpl<$Res, $Val extends StudentStatsModel>
    implements $StudentStatsModelCopyWith<$Res> {
  _$StudentStatsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? courseId = null,
    Object? testesAverage = null,
    Object? testesReportAverage = null,
    Object? attendancesPercent = null,
    Object? attendancesCountAll = null,
    Object? attendancesCountPresent = null,
    Object? attendancesCountAbsent = null,
    Object? dailypointsAverage = null,
    Object? dailypointsAverageFinal = null,
    Object? dailypointsCountAll = null,
    Object? finalAverage = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      testesAverage: null == testesAverage
          ? _value.testesAverage
          : testesAverage // ignore: cast_nullable_to_non_nullable
              as double,
      testesReportAverage: null == testesReportAverage
          ? _value.testesReportAverage
          : testesReportAverage // ignore: cast_nullable_to_non_nullable
              as double,
      attendancesPercent: null == attendancesPercent
          ? _value.attendancesPercent
          : attendancesPercent // ignore: cast_nullable_to_non_nullable
              as double,
      attendancesCountAll: null == attendancesCountAll
          ? _value.attendancesCountAll
          : attendancesCountAll // ignore: cast_nullable_to_non_nullable
              as int,
      attendancesCountPresent: null == attendancesCountPresent
          ? _value.attendancesCountPresent
          : attendancesCountPresent // ignore: cast_nullable_to_non_nullable
              as int,
      attendancesCountAbsent: null == attendancesCountAbsent
          ? _value.attendancesCountAbsent
          : attendancesCountAbsent // ignore: cast_nullable_to_non_nullable
              as int,
      dailypointsAverage: null == dailypointsAverage
          ? _value.dailypointsAverage
          : dailypointsAverage // ignore: cast_nullable_to_non_nullable
              as double,
      dailypointsAverageFinal: null == dailypointsAverageFinal
          ? _value.dailypointsAverageFinal
          : dailypointsAverageFinal // ignore: cast_nullable_to_non_nullable
              as double,
      dailypointsCountAll: null == dailypointsCountAll
          ? _value.dailypointsCountAll
          : dailypointsCountAll // ignore: cast_nullable_to_non_nullable
              as int,
      finalAverage: null == finalAverage
          ? _value.finalAverage
          : finalAverage // ignore: cast_nullable_to_non_nullable
              as double,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StudentStatsModelImplCopyWith<$Res>
    implements $StudentStatsModelCopyWith<$Res> {
  factory _$$StudentStatsModelImplCopyWith(_$StudentStatsModelImpl value,
          $Res Function(_$StudentStatsModelImpl) then) =
      __$$StudentStatsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String studentId,
      String courseId,
      double testesAverage,
      double testesReportAverage,
      double attendancesPercent,
      int attendancesCountAll,
      int attendancesCountPresent,
      int attendancesCountAbsent,
      double dailypointsAverage,
      double dailypointsAverageFinal,
      int dailypointsCountAll,
      double finalAverage,
      @NullableTimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$StudentStatsModelImplCopyWithImpl<$Res>
    extends _$StudentStatsModelCopyWithImpl<$Res, _$StudentStatsModelImpl>
    implements _$$StudentStatsModelImplCopyWith<$Res> {
  __$$StudentStatsModelImplCopyWithImpl(_$StudentStatsModelImpl _value,
      $Res Function(_$StudentStatsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? courseId = null,
    Object? testesAverage = null,
    Object? testesReportAverage = null,
    Object? attendancesPercent = null,
    Object? attendancesCountAll = null,
    Object? attendancesCountPresent = null,
    Object? attendancesCountAbsent = null,
    Object? dailypointsAverage = null,
    Object? dailypointsAverageFinal = null,
    Object? dailypointsCountAll = null,
    Object? finalAverage = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$StudentStatsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      testesAverage: null == testesAverage
          ? _value.testesAverage
          : testesAverage // ignore: cast_nullable_to_non_nullable
              as double,
      testesReportAverage: null == testesReportAverage
          ? _value.testesReportAverage
          : testesReportAverage // ignore: cast_nullable_to_non_nullable
              as double,
      attendancesPercent: null == attendancesPercent
          ? _value.attendancesPercent
          : attendancesPercent // ignore: cast_nullable_to_non_nullable
              as double,
      attendancesCountAll: null == attendancesCountAll
          ? _value.attendancesCountAll
          : attendancesCountAll // ignore: cast_nullable_to_non_nullable
              as int,
      attendancesCountPresent: null == attendancesCountPresent
          ? _value.attendancesCountPresent
          : attendancesCountPresent // ignore: cast_nullable_to_non_nullable
              as int,
      attendancesCountAbsent: null == attendancesCountAbsent
          ? _value.attendancesCountAbsent
          : attendancesCountAbsent // ignore: cast_nullable_to_non_nullable
              as int,
      dailypointsAverage: null == dailypointsAverage
          ? _value.dailypointsAverage
          : dailypointsAverage // ignore: cast_nullable_to_non_nullable
              as double,
      dailypointsAverageFinal: null == dailypointsAverageFinal
          ? _value.dailypointsAverageFinal
          : dailypointsAverageFinal // ignore: cast_nullable_to_non_nullable
              as double,
      dailypointsCountAll: null == dailypointsCountAll
          ? _value.dailypointsCountAll
          : dailypointsCountAll // ignore: cast_nullable_to_non_nullable
              as int,
      finalAverage: null == finalAverage
          ? _value.finalAverage
          : finalAverage // ignore: cast_nullable_to_non_nullable
              as double,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentStatsModelImpl
    with DiagnosticableTreeMixin
    implements _StudentStatsModel {
  const _$StudentStatsModelImpl(
      {this.id = '',
      this.studentId = '',
      this.courseId = '',
      this.testesAverage = 0,
      this.testesReportAverage = 0,
      this.attendancesPercent = 0,
      this.attendancesCountAll = 0,
      this.attendancesCountPresent = 0,
      this.attendancesCountAbsent = 0,
      this.dailypointsAverage = 0,
      this.dailypointsAverageFinal = 0,
      this.dailypointsCountAll = 0,
      this.finalAverage = 0,
      @NullableTimestampConverter() this.updatedAt});

  factory _$StudentStatsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentStatsModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String studentId;
  @override
  @JsonKey()
  final String courseId;
  @override
  @JsonKey()
  final double testesAverage;
  @override
  @JsonKey()
  final double testesReportAverage;
  @override
  @JsonKey()
  final double attendancesPercent;
  @override
  @JsonKey()
  final int attendancesCountAll;
  @override
  @JsonKey()
  final int attendancesCountPresent;
  @override
  @JsonKey()
  final int attendancesCountAbsent;
  @override
  @JsonKey()
  final double dailypointsAverage;
  @override
  @JsonKey()
  final double dailypointsAverageFinal;
  @override
  @JsonKey()
  final int dailypointsCountAll;
  @override
  @JsonKey()
  final double finalAverage;
  @override
  @NullableTimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StudentStatsModel(id: $id, studentId: $studentId, courseId: $courseId, testesAverage: $testesAverage, testesReportAverage: $testesReportAverage, attendancesPercent: $attendancesPercent, attendancesCountAll: $attendancesCountAll, attendancesCountPresent: $attendancesCountPresent, attendancesCountAbsent: $attendancesCountAbsent, dailypointsAverage: $dailypointsAverage, dailypointsAverageFinal: $dailypointsAverageFinal, dailypointsCountAll: $dailypointsCountAll, finalAverage: $finalAverage, updatedAt: $updatedAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StudentStatsModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('studentId', studentId))
      ..add(DiagnosticsProperty('courseId', courseId))
      ..add(DiagnosticsProperty('testesAverage', testesAverage))
      ..add(DiagnosticsProperty('testesReportAverage', testesReportAverage))
      ..add(DiagnosticsProperty('attendancesPercent', attendancesPercent))
      ..add(DiagnosticsProperty('attendancesCountAll', attendancesCountAll))
      ..add(DiagnosticsProperty(
          'attendancesCountPresent', attendancesCountPresent))
      ..add(
          DiagnosticsProperty('attendancesCountAbsent', attendancesCountAbsent))
      ..add(DiagnosticsProperty('dailypointsAverage', dailypointsAverage))
      ..add(DiagnosticsProperty(
          'dailypointsAverageFinal', dailypointsAverageFinal))
      ..add(DiagnosticsProperty('dailypointsCountAll', dailypointsCountAll))
      ..add(DiagnosticsProperty('finalAverage', finalAverage))
      ..add(DiagnosticsProperty('updatedAt', updatedAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentStatsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.testesAverage, testesAverage) ||
                other.testesAverage == testesAverage) &&
            (identical(other.testesReportAverage, testesReportAverage) ||
                other.testesReportAverage == testesReportAverage) &&
            (identical(other.attendancesPercent, attendancesPercent) ||
                other.attendancesPercent == attendancesPercent) &&
            (identical(other.attendancesCountAll, attendancesCountAll) ||
                other.attendancesCountAll == attendancesCountAll) &&
            (identical(
                    other.attendancesCountPresent, attendancesCountPresent) ||
                other.attendancesCountPresent == attendancesCountPresent) &&
            (identical(other.attendancesCountAbsent, attendancesCountAbsent) ||
                other.attendancesCountAbsent == attendancesCountAbsent) &&
            (identical(other.dailypointsAverage, dailypointsAverage) ||
                other.dailypointsAverage == dailypointsAverage) &&
            (identical(
                    other.dailypointsAverageFinal, dailypointsAverageFinal) ||
                other.dailypointsAverageFinal == dailypointsAverageFinal) &&
            (identical(other.dailypointsCountAll, dailypointsCountAll) ||
                other.dailypointsCountAll == dailypointsCountAll) &&
            (identical(other.finalAverage, finalAverage) ||
                other.finalAverage == finalAverage) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      studentId,
      courseId,
      testesAverage,
      testesReportAverage,
      attendancesPercent,
      attendancesCountAll,
      attendancesCountPresent,
      attendancesCountAbsent,
      dailypointsAverage,
      dailypointsAverageFinal,
      dailypointsCountAll,
      finalAverage,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentStatsModelImplCopyWith<_$StudentStatsModelImpl> get copyWith =>
      __$$StudentStatsModelImplCopyWithImpl<_$StudentStatsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentStatsModelImplToJson(
      this,
    );
  }
}

abstract class _StudentStatsModel implements StudentStatsModel {
  const factory _StudentStatsModel(
          {final String id,
          final String studentId,
          final String courseId,
          final double testesAverage,
          final double testesReportAverage,
          final double attendancesPercent,
          final int attendancesCountAll,
          final int attendancesCountPresent,
          final int attendancesCountAbsent,
          final double dailypointsAverage,
          final double dailypointsAverageFinal,
          final int dailypointsCountAll,
          final double finalAverage,
          @NullableTimestampConverter() final DateTime? updatedAt}) =
      _$StudentStatsModelImpl;

  factory _StudentStatsModel.fromJson(Map<String, dynamic> json) =
      _$StudentStatsModelImpl.fromJson;

  @override
  String get id;
  @override
  String get studentId;
  @override
  String get courseId;
  @override
  double get testesAverage;
  @override
  double get testesReportAverage;
  @override
  double get attendancesPercent;
  @override
  int get attendancesCountAll;
  @override
  int get attendancesCountPresent;
  @override
  int get attendancesCountAbsent;
  @override
  double get dailypointsAverage;
  @override
  double get dailypointsAverageFinal;
  @override
  int get dailypointsCountAll;
  @override
  double get finalAverage;
  @override
  @NullableTimestampConverter()
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$StudentStatsModelImplCopyWith<_$StudentStatsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
