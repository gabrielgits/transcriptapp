// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnswerOptionModel _$AnswerOptionModelFromJson(Map<String, dynamic> json) {
  return _AnswerOptionModel.fromJson(json);
}

/// @nodoc
mixin _$AnswerOptionModel {
  String get id => throw _privateConstructorUsedError;

  /// Display letter: A, B, C…
  String get line => throw _privateConstructorUsedError;
  String get answer => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AnswerOptionModelCopyWith<AnswerOptionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnswerOptionModelCopyWith<$Res> {
  factory $AnswerOptionModelCopyWith(
          AnswerOptionModel value, $Res Function(AnswerOptionModel) then) =
      _$AnswerOptionModelCopyWithImpl<$Res, AnswerOptionModel>;
  @useResult
  $Res call({String id, String line, String answer});
}

/// @nodoc
class _$AnswerOptionModelCopyWithImpl<$Res, $Val extends AnswerOptionModel>
    implements $AnswerOptionModelCopyWith<$Res> {
  _$AnswerOptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? line = null,
    Object? answer = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      line: null == line
          ? _value.line
          : line // ignore: cast_nullable_to_non_nullable
              as String,
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnswerOptionModelImplCopyWith<$Res>
    implements $AnswerOptionModelCopyWith<$Res> {
  factory _$$AnswerOptionModelImplCopyWith(_$AnswerOptionModelImpl value,
          $Res Function(_$AnswerOptionModelImpl) then) =
      __$$AnswerOptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String line, String answer});
}

/// @nodoc
class __$$AnswerOptionModelImplCopyWithImpl<$Res>
    extends _$AnswerOptionModelCopyWithImpl<$Res, _$AnswerOptionModelImpl>
    implements _$$AnswerOptionModelImplCopyWith<$Res> {
  __$$AnswerOptionModelImplCopyWithImpl(_$AnswerOptionModelImpl _value,
      $Res Function(_$AnswerOptionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? line = null,
    Object? answer = null,
  }) {
    return _then(_$AnswerOptionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      line: null == line
          ? _value.line
          : line // ignore: cast_nullable_to_non_nullable
              as String,
      answer: null == answer
          ? _value.answer
          : answer // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnswerOptionModelImpl
    with DiagnosticableTreeMixin
    implements _AnswerOptionModel {
  const _$AnswerOptionModelImpl(
      {this.id = '', this.line = '', this.answer = ''});

  factory _$AnswerOptionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnswerOptionModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;

  /// Display letter: A, B, C…
  @override
  @JsonKey()
  final String line;
  @override
  @JsonKey()
  final String answer;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AnswerOptionModel(id: $id, line: $line, answer: $answer)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AnswerOptionModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('line', line))
      ..add(DiagnosticsProperty('answer', answer));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnswerOptionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.line, line) || other.line == line) &&
            (identical(other.answer, answer) || other.answer == answer));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, line, answer);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AnswerOptionModelImplCopyWith<_$AnswerOptionModelImpl> get copyWith =>
      __$$AnswerOptionModelImplCopyWithImpl<_$AnswerOptionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnswerOptionModelImplToJson(
      this,
    );
  }
}

abstract class _AnswerOptionModel implements AnswerOptionModel {
  const factory _AnswerOptionModel(
      {final String id,
      final String line,
      final String answer}) = _$AnswerOptionModelImpl;

  factory _AnswerOptionModel.fromJson(Map<String, dynamic> json) =
      _$AnswerOptionModelImpl.fromJson;

  @override
  String get id;
  @override

  /// Display letter: A, B, C…
  String get line;
  @override
  String get answer;
  @override
  @JsonKey(ignore: true)
  _$$AnswerOptionModelImplCopyWith<_$AnswerOptionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExamQuestionModel _$ExamQuestionModelFromJson(Map<String, dynamic> json) {
  return _ExamQuestionModel.fromJson(json);
}

/// @nodoc
mixin _$ExamQuestionModel {
  String get id => throw _privateConstructorUsedError;
  String get question => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  List<AnswerOptionModel> get answers => throw _privateConstructorUsedError;
  String get correctAnswerId => throw _privateConstructorUsedError;
  String get correctLine => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExamQuestionModelCopyWith<ExamQuestionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExamQuestionModelCopyWith<$Res> {
  factory $ExamQuestionModelCopyWith(
          ExamQuestionModel value, $Res Function(ExamQuestionModel) then) =
      _$ExamQuestionModelCopyWithImpl<$Res, ExamQuestionModel>;
  @useResult
  $Res call(
      {String id,
      String question,
      int order,
      List<AnswerOptionModel> answers,
      String correctAnswerId,
      String correctLine});
}

/// @nodoc
class _$ExamQuestionModelCopyWithImpl<$Res, $Val extends ExamQuestionModel>
    implements $ExamQuestionModelCopyWith<$Res> {
  _$ExamQuestionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? question = null,
    Object? order = null,
    Object? answers = null,
    Object? correctAnswerId = null,
    Object? correctLine = null,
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
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      answers: null == answers
          ? _value.answers
          : answers // ignore: cast_nullable_to_non_nullable
              as List<AnswerOptionModel>,
      correctAnswerId: null == correctAnswerId
          ? _value.correctAnswerId
          : correctAnswerId // ignore: cast_nullable_to_non_nullable
              as String,
      correctLine: null == correctLine
          ? _value.correctLine
          : correctLine // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ExamQuestionModelImplCopyWith<$Res>
    implements $ExamQuestionModelCopyWith<$Res> {
  factory _$$ExamQuestionModelImplCopyWith(_$ExamQuestionModelImpl value,
          $Res Function(_$ExamQuestionModelImpl) then) =
      __$$ExamQuestionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String question,
      int order,
      List<AnswerOptionModel> answers,
      String correctAnswerId,
      String correctLine});
}

/// @nodoc
class __$$ExamQuestionModelImplCopyWithImpl<$Res>
    extends _$ExamQuestionModelCopyWithImpl<$Res, _$ExamQuestionModelImpl>
    implements _$$ExamQuestionModelImplCopyWith<$Res> {
  __$$ExamQuestionModelImplCopyWithImpl(_$ExamQuestionModelImpl _value,
      $Res Function(_$ExamQuestionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? question = null,
    Object? order = null,
    Object? answers = null,
    Object? correctAnswerId = null,
    Object? correctLine = null,
  }) {
    return _then(_$ExamQuestionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as String,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      answers: null == answers
          ? _value._answers
          : answers // ignore: cast_nullable_to_non_nullable
              as List<AnswerOptionModel>,
      correctAnswerId: null == correctAnswerId
          ? _value.correctAnswerId
          : correctAnswerId // ignore: cast_nullable_to_non_nullable
              as String,
      correctLine: null == correctLine
          ? _value.correctLine
          : correctLine // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ExamQuestionModelImpl extends _ExamQuestionModel
    with DiagnosticableTreeMixin {
  const _$ExamQuestionModelImpl(
      {this.id = '',
      this.question = '',
      this.order = 0,
      final List<AnswerOptionModel> answers = const <AnswerOptionModel>[],
      this.correctAnswerId = '',
      this.correctLine = ''})
      : _answers = answers,
        super._();

  factory _$ExamQuestionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExamQuestionModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String question;
  @override
  @JsonKey()
  final int order;
  final List<AnswerOptionModel> _answers;
  @override
  @JsonKey()
  List<AnswerOptionModel> get answers {
    if (_answers is EqualUnmodifiableListView) return _answers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_answers);
  }

  @override
  @JsonKey()
  final String correctAnswerId;
  @override
  @JsonKey()
  final String correctLine;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ExamQuestionModel(id: $id, question: $question, order: $order, answers: $answers, correctAnswerId: $correctAnswerId, correctLine: $correctLine)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ExamQuestionModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('question', question))
      ..add(DiagnosticsProperty('order', order))
      ..add(DiagnosticsProperty('answers', answers))
      ..add(DiagnosticsProperty('correctAnswerId', correctAnswerId))
      ..add(DiagnosticsProperty('correctLine', correctLine));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExamQuestionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.order, order) || other.order == order) &&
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
      order,
      const DeepCollectionEquality().hash(_answers),
      correctAnswerId,
      correctLine);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExamQuestionModelImplCopyWith<_$ExamQuestionModelImpl> get copyWith =>
      __$$ExamQuestionModelImplCopyWithImpl<_$ExamQuestionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExamQuestionModelImplToJson(
      this,
    );
  }
}

abstract class _ExamQuestionModel extends ExamQuestionModel {
  const factory _ExamQuestionModel(
      {final String id,
      final String question,
      final int order,
      final List<AnswerOptionModel> answers,
      final String correctAnswerId,
      final String correctLine}) = _$ExamQuestionModelImpl;
  const _ExamQuestionModel._() : super._();

  factory _ExamQuestionModel.fromJson(Map<String, dynamic> json) =
      _$ExamQuestionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get question;
  @override
  int get order;
  @override
  List<AnswerOptionModel> get answers;
  @override
  String get correctAnswerId;
  @override
  String get correctLine;
  @override
  @JsonKey(ignore: true)
  _$$ExamQuestionModelImplCopyWith<_$ExamQuestionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
