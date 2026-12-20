// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teste_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TesteReportModel {
  double get average => throw _privateConstructorUsedError;
  List<TesteModel> get testes => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $TesteReportModelCopyWith<TesteReportModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TesteReportModelCopyWith<$Res> {
  factory $TesteReportModelCopyWith(
          TesteReportModel value, $Res Function(TesteReportModel) then) =
      _$TesteReportModelCopyWithImpl<$Res, TesteReportModel>;
  @useResult
  $Res call({double average, List<TesteModel> testes});
}

/// @nodoc
class _$TesteReportModelCopyWithImpl<$Res, $Val extends TesteReportModel>
    implements $TesteReportModelCopyWith<$Res> {
  _$TesteReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? average = null,
    Object? testes = null,
  }) {
    return _then(_value.copyWith(
      average: null == average
          ? _value.average
          : average // ignore: cast_nullable_to_non_nullable
              as double,
      testes: null == testes
          ? _value.testes
          : testes // ignore: cast_nullable_to_non_nullable
              as List<TesteModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TesteReportModelImplCopyWith<$Res>
    implements $TesteReportModelCopyWith<$Res> {
  factory _$$TesteReportModelImplCopyWith(_$TesteReportModelImpl value,
          $Res Function(_$TesteReportModelImpl) then) =
      __$$TesteReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double average, List<TesteModel> testes});
}

/// @nodoc
class __$$TesteReportModelImplCopyWithImpl<$Res>
    extends _$TesteReportModelCopyWithImpl<$Res, _$TesteReportModelImpl>
    implements _$$TesteReportModelImplCopyWith<$Res> {
  __$$TesteReportModelImplCopyWithImpl(_$TesteReportModelImpl _value,
      $Res Function(_$TesteReportModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? average = null,
    Object? testes = null,
  }) {
    return _then(_$TesteReportModelImpl(
      average: null == average
          ? _value.average
          : average // ignore: cast_nullable_to_non_nullable
              as double,
      testes: null == testes
          ? _value._testes
          : testes // ignore: cast_nullable_to_non_nullable
              as List<TesteModel>,
    ));
  }
}

/// @nodoc

class _$TesteReportModelImpl
    with DiagnosticableTreeMixin
    implements _TesteReportModel {
  const _$TesteReportModelImpl(
      {this.average = 0, final List<TesteModel> testes = const <TesteModel>[]})
      : _testes = testes;

  @override
  @JsonKey()
  final double average;
  final List<TesteModel> _testes;
  @override
  @JsonKey()
  List<TesteModel> get testes {
    if (_testes is EqualUnmodifiableListView) return _testes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_testes);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TesteReportModel(average: $average, testes: $testes)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TesteReportModel'))
      ..add(DiagnosticsProperty('average', average))
      ..add(DiagnosticsProperty('testes', testes));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TesteReportModelImpl &&
            (identical(other.average, average) || other.average == average) &&
            const DeepCollectionEquality().equals(other._testes, _testes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, average, const DeepCollectionEquality().hash(_testes));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TesteReportModelImplCopyWith<_$TesteReportModelImpl> get copyWith =>
      __$$TesteReportModelImplCopyWithImpl<_$TesteReportModelImpl>(
          this, _$identity);
}

abstract class _TesteReportModel implements TesteReportModel {
  const factory _TesteReportModel(
      {final double average,
      final List<TesteModel> testes}) = _$TesteReportModelImpl;

  @override
  double get average;
  @override
  List<TesteModel> get testes;
  @override
  @JsonKey(ignore: true)
  _$$TesteReportModelImplCopyWith<_$TesteReportModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
