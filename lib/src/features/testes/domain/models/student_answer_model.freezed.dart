// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_answer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StudentAnswerModel _$StudentAnswerModelFromJson(Map<String, dynamic> json) {
  return _StudentAnswerModel.fromJson(json);
}

/// @nodoc
mixin _$StudentAnswerModel {
  String get id => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  String get testeId => throw _privateConstructorUsedError;
  String get answerId => throw _privateConstructorUsedError;
  bool get correct => throw _privateConstructorUsedError;
  AnsweredQuestionModel get question => throw _privateConstructorUsedError;
  AnswerModel? get answer => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StudentAnswerModelCopyWith<StudentAnswerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentAnswerModelCopyWith<$Res> {
  factory $StudentAnswerModelCopyWith(
          StudentAnswerModel value, $Res Function(StudentAnswerModel) then) =
      _$StudentAnswerModelCopyWithImpl<$Res, StudentAnswerModel>;
  @useResult
  $Res call(
      {String id,
      String studentId,
      String testeId,
      String answerId,
      bool correct,
      AnsweredQuestionModel question,
      AnswerModel? answer});

  $AnsweredQuestionModelCopyWith<$Res> get question;
  $AnswerModelCopyWith<$Res>? get answer;
}

/// @nodoc
class _$StudentAnswerModelCopyWithImpl<$Res, $Val extends StudentAnswerModel>
    implements $StudentAnswerModelCopyWith<$Res> {
  _$StudentAnswerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? testeId = null,
    Object? answerId = null,
    Object? correct = null,
    Object? question = null,
    Object? answer = freezed,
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
      testeId: null == testeId
          ? _value.testeId
          : testeId // ignore: cast_nullable_to_non_nullable
              as String,
      answerId: null == answerId
          ? _value.answerId
          : answerId // ignore: cast_nullable_to_non_nullable
              as String,
      correct: null == correct
          ? _value.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as bool,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as AnsweredQuestionModel,
      answer: freezed == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as AnswerModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AnsweredQuestionModelCopyWith<$Res> get question {
    return $AnsweredQuestionModelCopyWith<$Res>(_value.question, (value) {
      return _then(_value.copyWith(question: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $AnswerModelCopyWith<$Res>? get answer {
    if (_value.answer == null) {
      return null;
    }

    return $AnswerModelCopyWith<$Res>(_value.answer!, (value) {
      return _then(_value.copyWith(answer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StudentAnswerModelImplCopyWith<$Res>
    implements $StudentAnswerModelCopyWith<$Res> {
  factory _$$StudentAnswerModelImplCopyWith(_$StudentAnswerModelImpl value,
          $Res Function(_$StudentAnswerModelImpl) then) =
      __$$StudentAnswerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String studentId,
      String testeId,
      String answerId,
      bool correct,
      AnsweredQuestionModel question,
      AnswerModel? answer});

  @override
  $AnsweredQuestionModelCopyWith<$Res> get question;
  @override
  $AnswerModelCopyWith<$Res>? get answer;
}

/// @nodoc
class __$$StudentAnswerModelImplCopyWithImpl<$Res>
    extends _$StudentAnswerModelCopyWithImpl<$Res, _$StudentAnswerModelImpl>
    implements _$$StudentAnswerModelImplCopyWith<$Res> {
  __$$StudentAnswerModelImplCopyWithImpl(_$StudentAnswerModelImpl _value,
      $Res Function(_$StudentAnswerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? testeId = null,
    Object? answerId = null,
    Object? correct = null,
    Object? question = null,
    Object? answer = freezed,
  }) {
    return _then(_$StudentAnswerModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      testeId: null == testeId
          ? _value.testeId
          : testeId // ignore: cast_nullable_to_non_nullable
              as String,
      answerId: null == answerId
          ? _value.answerId
          : answerId // ignore: cast_nullable_to_non_nullable
              as String,
      correct: null == correct
          ? _value.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as bool,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as AnsweredQuestionModel,
      answer: freezed == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as AnswerModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentAnswerModelImpl extends _StudentAnswerModel
    with DiagnosticableTreeMixin {
  const _$StudentAnswerModelImpl(
      {this.id = '',
      this.studentId = '',
      this.testeId = '',
      this.answerId = '',
      this.correct = false,
      this.question = const AnsweredQuestionModel(),
      this.answer})
      : super._();

  factory _$StudentAnswerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentAnswerModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String studentId;
  @override
  @JsonKey()
  final String testeId;
  @override
  @JsonKey()
  final String answerId;
  @override
  @JsonKey()
  final bool correct;
  @override
  @JsonKey()
  final AnsweredQuestionModel question;
  @override
  final AnswerModel? answer;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StudentAnswerModel(id: $id, studentId: $studentId, testeId: $testeId, answerId: $answerId, correct: $correct, question: $question, answer: $answer)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StudentAnswerModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('studentId', studentId))
      ..add(DiagnosticsProperty('testeId', testeId))
      ..add(DiagnosticsProperty('answerId', answerId))
      ..add(DiagnosticsProperty('correct', correct))
      ..add(DiagnosticsProperty('question', question))
      ..add(DiagnosticsProperty('answer', answer));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentAnswerModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.testeId, testeId) || other.testeId == testeId) &&
            (identical(other.answerId, answerId) ||
                other.answerId == answerId) &&
            (identical(other.correct, correct) || other.correct == correct) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.answer, answer) || other.answer == answer));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, studentId, testeId, answerId, correct, question, answer);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentAnswerModelImplCopyWith<_$StudentAnswerModelImpl> get copyWith =>
      __$$StudentAnswerModelImplCopyWithImpl<_$StudentAnswerModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentAnswerModelImplToJson(
      this,
    );
  }
}

abstract class _StudentAnswerModel extends StudentAnswerModel {
  const factory _StudentAnswerModel(
      {final String id,
      final String studentId,
      final String testeId,
      final String answerId,
      final bool correct,
      final AnsweredQuestionModel question,
      final AnswerModel? answer}) = _$StudentAnswerModelImpl;
  const _StudentAnswerModel._() : super._();

  factory _StudentAnswerModel.fromJson(Map<String, dynamic> json) =
      _$StudentAnswerModelImpl.fromJson;

  @override
  String get id;
  @override
  String get studentId;
  @override
  String get testeId;
  @override
  String get answerId;
  @override
  bool get correct;
  @override
  AnsweredQuestionModel get question;
  @override
  AnswerModel? get answer;
  @override
  @JsonKey(ignore: true)
  _$$StudentAnswerModelImplCopyWith<_$StudentAnswerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
