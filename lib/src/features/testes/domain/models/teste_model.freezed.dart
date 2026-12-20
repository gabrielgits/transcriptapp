// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teste_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TesteModel _$TesteModelFromJson(Map<String, dynamic> json) {
  return _TesteModel.fromJson(json);
}

/// @nodoc
mixin _$TesteModel {
  String get id => throw _privateConstructorUsedError;

  /// 'pending' | 'ongoing' | 'finished' | 'missing'
  String get status => throw _privateConstructorUsedError;
  double get score => throw _privateConstructorUsedError;
  double get points => throw _privateConstructorUsedError;
  String get examId => throw _privateConstructorUsedError;
  String get courseId => throw _privateConstructorUsedError;
  ExamModel get exam => throw _privateConstructorUsedError;
  bool get excludeFromAverage => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  int get correctCount => throw _privateConstructorUsedError;
  int get questionCount => throw _privateConstructorUsedError;

  /// Set by `submitTest` when the time limit was exceeded.
  bool get expired => throw _privateConstructorUsedError;
  @NullableTimestampConverter()
  DateTime? get startedAt => throw _privateConstructorUsedError;
  @NullableTimestampConverter()
  DateTime? get finishedAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TesteModelCopyWith<TesteModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TesteModelCopyWith<$Res> {
  factory $TesteModelCopyWith(
          TesteModel value, $Res Function(TesteModel) then) =
      _$TesteModelCopyWithImpl<$Res, TesteModel>;
  @useResult
  $Res call(
      {String id,
      String status,
      double score,
      double points,
      String examId,
      String courseId,
      ExamModel exam,
      bool excludeFromAverage,
      String studentId,
      int correctCount,
      int questionCount,
      bool expired,
      @NullableTimestampConverter() DateTime? startedAt,
      @NullableTimestampConverter() DateTime? finishedAt,
      @TimestampConverter() DateTime createdAt});

  $ExamModelCopyWith<$Res> get exam;
}

/// @nodoc
class _$TesteModelCopyWithImpl<$Res, $Val extends TesteModel>
    implements $TesteModelCopyWith<$Res> {
  _$TesteModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? score = null,
    Object? points = null,
    Object? examId = null,
    Object? courseId = null,
    Object? exam = null,
    Object? excludeFromAverage = null,
    Object? studentId = null,
    Object? correctCount = null,
    Object? questionCount = null,
    Object? expired = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as double,
      points: null == points
          ? _value.points
          : points // ignore: cast_nullable_to_non_nullable
              as double,
      examId: null == examId
          ? _value.examId
          : examId // ignore: cast_nullable_to_non_nullable
              as String,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      exam: null == exam
          ? _value.exam
          : exam // ignore: cast_nullable_to_non_nullable
              as ExamModel,
      excludeFromAverage: null == excludeFromAverage
          ? _value.excludeFromAverage
          : excludeFromAverage // ignore: cast_nullable_to_non_nullable
              as bool,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      correctCount: null == correctCount
          ? _value.correctCount
          : correctCount // ignore: cast_nullable_to_non_nullable
              as int,
      questionCount: null == questionCount
          ? _value.questionCount
          : questionCount // ignore: cast_nullable_to_non_nullable
              as int,
      expired: null == expired
          ? _value.expired
          : expired // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      finishedAt: freezed == finishedAt
          ? _value.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ExamModelCopyWith<$Res> get exam {
    return $ExamModelCopyWith<$Res>(_value.exam, (value) {
      return _then(_value.copyWith(exam: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TesteModelImplCopyWith<$Res>
    implements $TesteModelCopyWith<$Res> {
  factory _$$TesteModelImplCopyWith(
          _$TesteModelImpl value, $Res Function(_$TesteModelImpl) then) =
      __$$TesteModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String status,
      double score,
      double points,
      String examId,
      String courseId,
      ExamModel exam,
      bool excludeFromAverage,
      String studentId,
      int correctCount,
      int questionCount,
      bool expired,
      @NullableTimestampConverter() DateTime? startedAt,
      @NullableTimestampConverter() DateTime? finishedAt,
      @TimestampConverter() DateTime createdAt});

  @override
  $ExamModelCopyWith<$Res> get exam;
}

/// @nodoc
class __$$TesteModelImplCopyWithImpl<$Res>
    extends _$TesteModelCopyWithImpl<$Res, _$TesteModelImpl>
    implements _$$TesteModelImplCopyWith<$Res> {
  __$$TesteModelImplCopyWithImpl(
      _$TesteModelImpl _value, $Res Function(_$TesteModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? status = null,
    Object? score = null,
    Object? points = null,
    Object? examId = null,
    Object? courseId = null,
    Object? exam = null,
    Object? excludeFromAverage = null,
    Object? studentId = null,
    Object? correctCount = null,
    Object? questionCount = null,
    Object? expired = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$TesteModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as double,
      points: null == points
          ? _value.points
          : points // ignore: cast_nullable_to_non_nullable
              as double,
      examId: null == examId
          ? _value.examId
          : examId // ignore: cast_nullable_to_non_nullable
              as String,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      exam: null == exam
          ? _value.exam
          : exam // ignore: cast_nullable_to_non_nullable
              as ExamModel,
      excludeFromAverage: null == excludeFromAverage
          ? _value.excludeFromAverage
          : excludeFromAverage // ignore: cast_nullable_to_non_nullable
              as bool,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      correctCount: null == correctCount
          ? _value.correctCount
          : correctCount // ignore: cast_nullable_to_non_nullable
              as int,
      questionCount: null == questionCount
          ? _value.questionCount
          : questionCount // ignore: cast_nullable_to_non_nullable
              as int,
      expired: null == expired
          ? _value.expired
          : expired // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      finishedAt: freezed == finishedAt
          ? _value.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TesteModelImpl extends _TesteModel with DiagnosticableTreeMixin {
  const _$TesteModelImpl(
      {this.id = '',
      this.status = 'pending',
      this.score = 0,
      this.points = 0,
      this.examId = '',
      this.courseId = '',
      required this.exam,
      this.excludeFromAverage = false,
      this.studentId = '',
      this.correctCount = 0,
      this.questionCount = 0,
      this.expired = false,
      @NullableTimestampConverter() this.startedAt,
      @NullableTimestampConverter() this.finishedAt,
      @TimestampConverter() required this.createdAt})
      : super._();

  factory _$TesteModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TesteModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;

  /// 'pending' | 'ongoing' | 'finished' | 'missing'
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final double score;
  @override
  @JsonKey()
  final double points;
  @override
  @JsonKey()
  final String examId;
  @override
  @JsonKey()
  final String courseId;
  @override
  final ExamModel exam;
  @override
  @JsonKey()
  final bool excludeFromAverage;
  @override
  @JsonKey()
  final String studentId;
  @override
  @JsonKey()
  final int correctCount;
  @override
  @JsonKey()
  final int questionCount;

  /// Set by `submitTest` when the time limit was exceeded.
  @override
  @JsonKey()
  final bool expired;
  @override
  @NullableTimestampConverter()
  final DateTime? startedAt;
  @override
  @NullableTimestampConverter()
  final DateTime? finishedAt;
  @override
  @TimestampConverter()
  final DateTime createdAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TesteModel(id: $id, status: $status, score: $score, points: $points, examId: $examId, courseId: $courseId, exam: $exam, excludeFromAverage: $excludeFromAverage, studentId: $studentId, correctCount: $correctCount, questionCount: $questionCount, expired: $expired, startedAt: $startedAt, finishedAt: $finishedAt, createdAt: $createdAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TesteModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('score', score))
      ..add(DiagnosticsProperty('points', points))
      ..add(DiagnosticsProperty('examId', examId))
      ..add(DiagnosticsProperty('courseId', courseId))
      ..add(DiagnosticsProperty('exam', exam))
      ..add(DiagnosticsProperty('excludeFromAverage', excludeFromAverage))
      ..add(DiagnosticsProperty('studentId', studentId))
      ..add(DiagnosticsProperty('correctCount', correctCount))
      ..add(DiagnosticsProperty('questionCount', questionCount))
      ..add(DiagnosticsProperty('expired', expired))
      ..add(DiagnosticsProperty('startedAt', startedAt))
      ..add(DiagnosticsProperty('finishedAt', finishedAt))
      ..add(DiagnosticsProperty('createdAt', createdAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TesteModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.points, points) || other.points == points) &&
            (identical(other.examId, examId) || other.examId == examId) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.exam, exam) || other.exam == exam) &&
            (identical(other.excludeFromAverage, excludeFromAverage) ||
                other.excludeFromAverage == excludeFromAverage) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.correctCount, correctCount) ||
                other.correctCount == correctCount) &&
            (identical(other.questionCount, questionCount) ||
                other.questionCount == questionCount) &&
            (identical(other.expired, expired) || other.expired == expired) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      status,
      score,
      points,
      examId,
      courseId,
      exam,
      excludeFromAverage,
      studentId,
      correctCount,
      questionCount,
      expired,
      startedAt,
      finishedAt,
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TesteModelImplCopyWith<_$TesteModelImpl> get copyWith =>
      __$$TesteModelImplCopyWithImpl<_$TesteModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TesteModelImplToJson(
      this,
    );
  }
}

abstract class _TesteModel extends TesteModel {
  const factory _TesteModel(
          {final String id,
          final String status,
          final double score,
          final double points,
          final String examId,
          final String courseId,
          required final ExamModel exam,
          final bool excludeFromAverage,
          final String studentId,
          final int correctCount,
          final int questionCount,
          final bool expired,
          @NullableTimestampConverter() final DateTime? startedAt,
          @NullableTimestampConverter() final DateTime? finishedAt,
          @TimestampConverter() required final DateTime createdAt}) =
      _$TesteModelImpl;
  const _TesteModel._() : super._();

  factory _TesteModel.fromJson(Map<String, dynamic> json) =
      _$TesteModelImpl.fromJson;

  @override
  String get id;
  @override

  /// 'pending' | 'ongoing' | 'finished' | 'missing'
  String get status;
  @override
  double get score;
  @override
  double get points;
  @override
  String get examId;
  @override
  String get courseId;
  @override
  ExamModel get exam;
  @override
  bool get excludeFromAverage;
  @override
  String get studentId;
  @override
  int get correctCount;
  @override
  int get questionCount;
  @override

  /// Set by `submitTest` when the time limit was exceeded.
  bool get expired;
  @override
  @NullableTimestampConverter()
  DateTime? get startedAt;
  @override
  @NullableTimestampConverter()
  DateTime? get finishedAt;
  @override
  @TimestampConverter()
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$TesteModelImplCopyWith<_$TesteModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
