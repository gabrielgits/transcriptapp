// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AttendanceReportModel {
  double get percent => throw _privateConstructorUsedError;
  int get countAll => throw _privateConstructorUsedError;
  int get countPresent => throw _privateConstructorUsedError;
  int get countAbsent => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $AttendanceReportModelCopyWith<AttendanceReportModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceReportModelCopyWith<$Res> {
  factory $AttendanceReportModelCopyWith(AttendanceReportModel value,
          $Res Function(AttendanceReportModel) then) =
      _$AttendanceReportModelCopyWithImpl<$Res, AttendanceReportModel>;
  @useResult
  $Res call({double percent, int countAll, int countPresent, int countAbsent});
}

/// @nodoc
class _$AttendanceReportModelCopyWithImpl<$Res,
        $Val extends AttendanceReportModel>
    implements $AttendanceReportModelCopyWith<$Res> {
  _$AttendanceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? percent = null,
    Object? countAll = null,
    Object? countPresent = null,
    Object? countAbsent = null,
  }) {
    return _then(_value.copyWith(
      percent: null == percent
          ? _value.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as double,
      countAll: null == countAll
          ? _value.countAll
          : countAll // ignore: cast_nullable_to_non_nullable
              as int,
      countPresent: null == countPresent
          ? _value.countPresent
          : countPresent // ignore: cast_nullable_to_non_nullable
              as int,
      countAbsent: null == countAbsent
          ? _value.countAbsent
          : countAbsent // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttendanceReportModelImplCopyWith<$Res>
    implements $AttendanceReportModelCopyWith<$Res> {
  factory _$$AttendanceReportModelImplCopyWith(
          _$AttendanceReportModelImpl value,
          $Res Function(_$AttendanceReportModelImpl) then) =
      __$$AttendanceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double percent, int countAll, int countPresent, int countAbsent});
}

/// @nodoc
class __$$AttendanceReportModelImplCopyWithImpl<$Res>
    extends _$AttendanceReportModelCopyWithImpl<$Res,
        _$AttendanceReportModelImpl>
    implements _$$AttendanceReportModelImplCopyWith<$Res> {
  __$$AttendanceReportModelImplCopyWithImpl(_$AttendanceReportModelImpl _value,
      $Res Function(_$AttendanceReportModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? percent = null,
    Object? countAll = null,
    Object? countPresent = null,
    Object? countAbsent = null,
  }) {
    return _then(_$AttendanceReportModelImpl(
      percent: null == percent
          ? _value.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as double,
      countAll: null == countAll
          ? _value.countAll
          : countAll // ignore: cast_nullable_to_non_nullable
              as int,
      countPresent: null == countPresent
          ? _value.countPresent
          : countPresent // ignore: cast_nullable_to_non_nullable
              as int,
      countAbsent: null == countAbsent
          ? _value.countAbsent
          : countAbsent // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$AttendanceReportModelImpl
    with DiagnosticableTreeMixin
    implements _AttendanceReportModel {
  const _$AttendanceReportModelImpl(
      {this.percent = 0,
      this.countAll = 0,
      this.countPresent = 0,
      this.countAbsent = 0});

  @override
  @JsonKey()
  final double percent;
  @override
  @JsonKey()
  final int countAll;
  @override
  @JsonKey()
  final int countPresent;
  @override
  @JsonKey()
  final int countAbsent;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AttendanceReportModel(percent: $percent, countAll: $countAll, countPresent: $countPresent, countAbsent: $countAbsent)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AttendanceReportModel'))
      ..add(DiagnosticsProperty('percent', percent))
      ..add(DiagnosticsProperty('countAll', countAll))
      ..add(DiagnosticsProperty('countPresent', countPresent))
      ..add(DiagnosticsProperty('countAbsent', countAbsent));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceReportModelImpl &&
            (identical(other.percent, percent) || other.percent == percent) &&
            (identical(other.countAll, countAll) ||
                other.countAll == countAll) &&
            (identical(other.countPresent, countPresent) ||
                other.countPresent == countPresent) &&
            (identical(other.countAbsent, countAbsent) ||
                other.countAbsent == countAbsent));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, percent, countAll, countPresent, countAbsent);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceReportModelImplCopyWith<_$AttendanceReportModelImpl>
      get copyWith => __$$AttendanceReportModelImplCopyWithImpl<
          _$AttendanceReportModelImpl>(this, _$identity);
}

abstract class _AttendanceReportModel implements AttendanceReportModel {
  const factory _AttendanceReportModel(
      {final double percent,
      final int countAll,
      final int countPresent,
      final int countAbsent}) = _$AttendanceReportModelImpl;

  @override
  double get percent;
  @override
  int get countAll;
  @override
  int get countPresent;
  @override
  int get countAbsent;
  @override
  @JsonKey(ignore: true)
  _$$AttendanceReportModelImplCopyWith<_$AttendanceReportModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
