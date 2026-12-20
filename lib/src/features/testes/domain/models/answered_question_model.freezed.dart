// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'answered_question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnsweredQuestionModel _$AnsweredQuestionModelFromJson(
    Map<String, dynamic> json) {
  return _AnsweredQuestionModel.fromJson(json);
}

/// @nodoc
mixin _$AnsweredQuestionModel {
  String get id => throw _privateConstructorUsedError;
  String get question => throw _privateConstructorUsedError;
  String get examId => throw _privateConstructorUsedError;
  List<AnswerModel> get answers => throw _privateConstructorUsedError;
  String? get correctAnswerId => throw _privateConstructorUsedError;
  String? get correctLine => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AnsweredQuestionModelCopyWith<AnsweredQuestionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnsweredQuestionModelCopyWith<$Res> {
  factory $AnsweredQuestionModelCopyWith(AnsweredQuestionModel value,
          $Res Function(AnsweredQuestionModel) then) =
      _$AnsweredQuestionModelCopyWithImpl<$Res, AnsweredQuestionModel>;
  @useResult
  $Res call(
      {String id,
      String question,
      String examId,
      List<AnswerModel> answers,
      String? correctAnswerId,
      String? correctLine});
}

/// @nodoc
class _$AnsweredQuestionModelCopyWithImpl<$Res,
        $Val extends AnsweredQuestionModel>
    implements $AnsweredQuestionModelCopyWith<$Res> {
  _$AnsweredQuestionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? question = null,
    Object? examId = null,
    Object? answers = null,
    Object? correctAnswerId = freezed,
    Object? correctLine = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      examId: null == examId
          ? _value.examId
          : examId // ignore: cast_nullable_to_non_nullable
              as String,
      answers: null == answers
          ? _value.answers
          : answers // ignore: cast_nullable_to_non_nullable
              as List<AnswerModel>,
      correctAnswerId: freezed == correctAnswerId
          ? _value.correctAnswerId
          : correctAnswerId // ignore: cast_nullable_to_non_nullable
              as String?,
      correctLine: freezed == correctLine
          ? _value.correctLine
          : correctLine // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnsweredQuestionModelImplCopyWith<$Res>
    implements $AnsweredQuestionModelCopyWith<$Res> {
  factory _$$AnsweredQuestionModelImplCopyWith(
          _$AnsweredQuestionModelImpl value,
          $Res Function(_$AnsweredQuestionModelImpl) then) =
      __$$AnsweredQuestionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String question,
      String examId,
      List<AnswerModel> answers,
      String? correctAnswerId,
      String? correctLine});
}

/// @nodoc
class __$$AnsweredQuestionModelImplCopyWithImpl<$Res>
    extends _$AnsweredQuestionModelCopyWithImpl<$Res,
        _$AnsweredQuestionModelImpl>
    implements _$$AnsweredQuestionModelImplCopyWith<$Res> {
  __$$AnsweredQuestionModelImplCopyWithImpl(_$AnsweredQuestionModelImpl _value,
      $Res Function(_$AnsweredQuestionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? question = null,
    Object? examId = null,
    Object? answers = null,
    Object? correctAnswerId = freezed,
    Object? correctLine = freezed,
  }) {
    return _then(_$AnsweredQuestionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      examId: null == examId
          ? _value.examId
          : examId // ignore: cast_nullable_to_non_nullable
              as String,
      answers: null == answers
          ? _value._answers
          : answers // ignore: cast_nullable_to_non_nullable
              as List<AnswerModel>,
      correctAnswerId: freezed == correctAnswerId
          ? _value.correctAnswerId
          : correctAnswerId // ignore: cast_nullable_to_non_nullable
              as String?,
      correctLine: freezed == correctLine
          ? _value.correctLine
          : correctLine // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnsweredQuestionModelImpl
    with DiagnosticableTreeMixin
    implements _AnsweredQuestionModel {
  const _$AnsweredQuestionModelImpl(
      {this.id = '',
      this.question = '',
      this.examId = '',
      final List<AnswerModel> answers = const <AnswerModel>[],
      this.correctAnswerId,
      this.correctLine})
      : _answers = answers;

  factory _$AnsweredQuestionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnsweredQuestionModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String question;
  @override
  @JsonKey()
  final String examId;
  final List<AnswerModel> _answers;
  @override
  @JsonKey()
  List<AnswerModel> get answers {
    if (_answers is EqualUnmodifiableListView) return _answers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_answers);
  }

  @override
  final String? correctAnswerId;
  @override
  final String? correctLine;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AnsweredQuestionModel(id: $id, question: $question, examId: $examId, answers: $answers, correctAnswerId: $correctAnswerId, correctLine: $correctLine)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AnsweredQuestionModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('question', question))
      ..add(DiagnosticsProperty('examId', examId))
      ..add(DiagnosticsProperty('answers', answers))
      ..add(DiagnosticsProperty('correctAnswerId', correctAnswerId))
      ..add(DiagnosticsProperty('correctLine', correctLine));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnsweredQuestionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.examId, examId) || other.examId == examId) &&
            const DeepCollectionEquality().equals(other._answers, _answers) &&
            (identical(other.correctAnswerId, correctAnswerId) ||
                other.correctAnswerId == correctAnswerId) &&
            (identical(other.correctLine, correctLine) ||
                other.correctLine == correctLine));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      question,
      examId,
      const DeepCollectionEquality().hash(_answers),
      correctAnswerId,
      correctLine);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AnsweredQuestionModelImplCopyWith<_$AnsweredQuestionModelImpl>
      get copyWith => __$$AnsweredQuestionModelImplCopyWithImpl<
          _$AnsweredQuestionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnsweredQuestionModelImplToJson(
      this,
    );
  }
}

abstract class _AnsweredQuestionModel implements AnsweredQuestionModel {
  const factory _AnsweredQuestionModel(
      {final String id,
      final String question,
      final String examId,
      final List<AnswerModel> answers,
      final String? correctAnswerId,
      final String? correctLine}) = _$AnsweredQuestionModelImpl;

  factory _AnsweredQuestionModel.fromJson(Map<String, dynamic> json) =
      _$AnsweredQuestionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get question;
  @override
  String get examId;
  @override
  List<AnswerModel> get answers;
  @override
  String? get correctAnswerId;
  @override
  String? get correctLine;
  @override
  @JsonKey(ignore: true)
  _$$AnsweredQuestionModelImplCopyWith<_$AnsweredQuestionModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
