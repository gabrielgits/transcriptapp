// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teste_play_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TestePlayModel {
  String get testeId => throw _privateConstructorUsedError;
  List<QuestionModel> get questions => throw _privateConstructorUsedError;
  DateTime get startedAt => throw _privateConstructorUsedError;

  /// Exam duration in minutes.
  int get timeMinutes => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $TestePlayModelCopyWith<TestePlayModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TestePlayModelCopyWith<$Res> {
  factory $TestePlayModelCopyWith(
          TestePlayModel value, $Res Function(TestePlayModel) then) =
      _$TestePlayModelCopyWithImpl<$Res, TestePlayModel>;
  @useResult
  $Res call(
      {String testeId,
      List<QuestionModel> questions,
      DateTime startedAt,
      int timeMinutes});
}

/// @nodoc
class _$TestePlayModelCopyWithImpl<$Res, $Val extends TestePlayModel>
    implements $TestePlayModelCopyWith<$Res> {
  _$TestePlayModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? testeId = null,
    Object? questions = null,
    Object? startedAt = null,
    Object? timeMinutes = null,
  }) {
    return _then(_value.copyWith(
      testeId: null == testeId
          ? _value.testeId
          : testeId // ignore: cast_nullable_to_non_nullable
              as String,
      questions: null == questions
          ? _value.questions
          : questions // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      timeMinutes: null == timeMinutes
          ? _value.timeMinutes
          : timeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TestePlayModelImplCopyWith<$Res>
    implements $TestePlayModelCopyWith<$Res> {
  factory _$$TestePlayModelImplCopyWith(_$TestePlayModelImpl value,
          $Res Function(_$TestePlayModelImpl) then) =
      __$$TestePlayModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String testeId,
      List<QuestionModel> questions,
      DateTime startedAt,
      int timeMinutes});
}

/// @nodoc
class __$$TestePlayModelImplCopyWithImpl<$Res>
    extends _$TestePlayModelCopyWithImpl<$Res, _$TestePlayModelImpl>
    implements _$$TestePlayModelImplCopyWith<$Res> {
  __$$TestePlayModelImplCopyWithImpl(
      _$TestePlayModelImpl _value, $Res Function(_$TestePlayModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? testeId = null,
    Object? questions = null,
    Object? startedAt = null,
    Object? timeMinutes = null,
  }) {
    return _then(_$TestePlayModelImpl(
      testeId: null == testeId
          ? _value.testeId
          : testeId // ignore: cast_nullable_to_non_nullable
              as String,
      questions: null == questions
          ? _value._questions
          : questions // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      timeMinutes: null == timeMinutes
          ? _value.timeMinutes
          : timeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$TestePlayModelImpl extends _TestePlayModel
    with DiagnosticableTreeMixin {
  const _$TestePlayModelImpl(
      {required this.testeId,
      required final List<QuestionModel> questions,
      required this.startedAt,
      required this.timeMinutes})
      : _questions = questions,
        super._();

  @override
  final String testeId;
  final List<QuestionModel> _questions;
  @override
  List<QuestionModel> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  @override
  final DateTime startedAt;

  /// Exam duration in minutes.
  @override
  final int timeMinutes;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TestePlayModel(testeId: $testeId, questions: $questions, startedAt: $startedAt, timeMinutes: $timeMinutes)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TestePlayModel'))
      ..add(DiagnosticsProperty('testeId', testeId))
      ..add(DiagnosticsProperty('questions', questions))
      ..add(DiagnosticsProperty('startedAt', startedAt))
      ..add(DiagnosticsProperty('timeMinutes', timeMinutes));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TestePlayModelImpl &&
            (identical(other.testeId, testeId) || other.testeId == testeId) &&
            const DeepCollectionEquality()
                .equals(other._questions, _questions) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.timeMinutes, timeMinutes) ||
                other.timeMinutes == timeMinutes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, testeId,
      const DeepCollectionEquality().hash(_questions), startedAt, timeMinutes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TestePlayModelImplCopyWith<_$TestePlayModelImpl> get copyWith =>
      __$$TestePlayModelImplCopyWithImpl<_$TestePlayModelImpl>(
          this, _$identity);
}

abstract class _TestePlayModel extends TestePlayModel {
  const factory _TestePlayModel(
      {required final String testeId,
      required final List<QuestionModel> questions,
      required final DateTime startedAt,
      required final int timeMinutes}) = _$TestePlayModelImpl;
  const _TestePlayModel._() : super._();

  @override
  String get testeId;
  @override
  List<QuestionModel> get questions;
  @override
  DateTime get startedAt;
  @override

  /// Exam duration in minutes.
  int get timeMinutes;
  @override
  @JsonKey(ignore: true)
  _$$TestePlayModelImplCopyWith<_$TestePlayModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
