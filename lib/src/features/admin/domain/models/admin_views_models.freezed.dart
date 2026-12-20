// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_views_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ExamResultModel {
  TesteModel get teste => throw _privateConstructorUsedError;
  String get studentName => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ExamResultModelCopyWith<ExamResultModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExamResultModelCopyWith<$Res> {
  factory $ExamResultModelCopyWith(
          ExamResultModel value, $Res Function(ExamResultModel) then) =
      _$ExamResultModelCopyWithImpl<$Res, ExamResultModel>;
  @useResult
  $Res call({TesteModel teste, String studentName});

  $TesteModelCopyWith<$Res> get teste;
}

/// @nodoc
class _$ExamResultModelCopyWithImpl<$Res, $Val extends ExamResultModel>
    implements $ExamResultModelCopyWith<$Res> {
  _$ExamResultModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? teste = null,
    Object? studentName = null,
  }) {
    return _then(_value.copyWith(
      teste: null == teste
          ? _value.teste
          : teste // ignore: cast_nullable_to_non_nullable
              as TesteModel,
      studentName: null == studentName
          ? _value.studentName
          : studentName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TesteModelCopyWith<$Res> get teste {
    return $TesteModelCopyWith<$Res>(_value.teste, (value) {
      return _then(_value.copyWith(teste: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ExamResultModelImplCopyWith<$Res>
    implements $ExamResultModelCopyWith<$Res> {
  factory _$$ExamResultModelImplCopyWith(_$ExamResultModelImpl value,
          $Res Function(_$ExamResultModelImpl) then) =
      __$$ExamResultModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({TesteModel teste, String studentName});

  @override
  $TesteModelCopyWith<$Res> get teste;
}

/// @nodoc
class __$$ExamResultModelImplCopyWithImpl<$Res>
    extends _$ExamResultModelCopyWithImpl<$Res, _$ExamResultModelImpl>
    implements _$$ExamResultModelImplCopyWith<$Res> {
  __$$ExamResultModelImplCopyWithImpl(
      _$ExamResultModelImpl _value, $Res Function(_$ExamResultModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? teste = null,
    Object? studentName = null,
  }) {
    return _then(_$ExamResultModelImpl(
      teste: null == teste
          ? _value.teste
          : teste // ignore: cast_nullable_to_non_nullable
              as TesteModel,
      studentName: null == studentName
          ? _value.studentName
          : studentName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ExamResultModelImpl
    with DiagnosticableTreeMixin
    implements _ExamResultModel {
  const _$ExamResultModelImpl({required this.teste, this.studentName = ''});

  @override
  final TesteModel teste;
  @override
  @JsonKey()
  final String studentName;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ExamResultModel(teste: $teste, studentName: $studentName)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ExamResultModel'))
      ..add(DiagnosticsProperty('teste', teste))
      ..add(DiagnosticsProperty('studentName', studentName));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExamResultModelImpl &&
            (identical(other.teste, teste) || other.teste == teste) &&
            (identical(other.studentName, studentName) ||
                other.studentName == studentName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, teste, studentName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExamResultModelImplCopyWith<_$ExamResultModelImpl> get copyWith =>
      __$$ExamResultModelImplCopyWithImpl<_$ExamResultModelImpl>(
          this, _$identity);
}

abstract class _ExamResultModel implements ExamResultModel {
  const factory _ExamResultModel(
      {required final TesteModel teste,
      final String studentName}) = _$ExamResultModelImpl;

  @override
  TesteModel get teste;
  @override
  String get studentName;
  @override
  @JsonKey(ignore: true)
  _$$ExamResultModelImplCopyWith<_$ExamResultModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$CourseDashboardModel {
  CourseModel get course => throw _privateConstructorUsedError;
  int get studentCount => throw _privateConstructorUsedError;
  int get openExamCount => throw _privateConstructorUsedError;

  /// Mean `stats.finalAverage` of the course students, `null` without stats.
  double? get averageFinal => throw _privateConstructorUsedError;
  List<ExamResultModel> get latestResults => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CourseDashboardModelCopyWith<CourseDashboardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseDashboardModelCopyWith<$Res> {
  factory $CourseDashboardModelCopyWith(CourseDashboardModel value,
          $Res Function(CourseDashboardModel) then) =
      _$CourseDashboardModelCopyWithImpl<$Res, CourseDashboardModel>;
  @useResult
  $Res call(
      {CourseModel course,
      int studentCount,
      int openExamCount,
      double? averageFinal,
      List<ExamResultModel> latestResults});

  $CourseModelCopyWith<$Res> get course;
}

/// @nodoc
class _$CourseDashboardModelCopyWithImpl<$Res,
        $Val extends CourseDashboardModel>
    implements $CourseDashboardModelCopyWith<$Res> {
  _$CourseDashboardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? course = null,
    Object? studentCount = null,
    Object? openExamCount = null,
    Object? averageFinal = freezed,
    Object? latestResults = null,
  }) {
    return _then(_value.copyWith(
      course: null == course
          ? _value.course
          : course // ignore: cast_nullable_to_non_nullable
              as CourseModel,
      studentCount: null == studentCount
          ? _value.studentCount
          : studentCount // ignore: cast_nullable_to_non_nullable
              as int,
      openExamCount: null == openExamCount
          ? _value.openExamCount
          : openExamCount // ignore: cast_nullable_to_non_nullable
              as int,
      averageFinal: freezed == averageFinal
          ? _value.averageFinal
          : averageFinal // ignore: cast_nullable_to_non_nullable
              as double?,
      latestResults: null == latestResults
          ? _value.latestResults
          : latestResults // ignore: cast_nullable_to_non_nullable
              as List<ExamResultModel>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CourseModelCopyWith<$Res> get course {
    return $CourseModelCopyWith<$Res>(_value.course, (value) {
      return _then(_value.copyWith(course: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CourseDashboardModelImplCopyWith<$Res>
    implements $CourseDashboardModelCopyWith<$Res> {
  factory _$$CourseDashboardModelImplCopyWith(_$CourseDashboardModelImpl value,
          $Res Function(_$CourseDashboardModelImpl) then) =
      __$$CourseDashboardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {CourseModel course,
      int studentCount,
      int openExamCount,
      double? averageFinal,
      List<ExamResultModel> latestResults});

  @override
  $CourseModelCopyWith<$Res> get course;
}

/// @nodoc
class __$$CourseDashboardModelImplCopyWithImpl<$Res>
    extends _$CourseDashboardModelCopyWithImpl<$Res, _$CourseDashboardModelImpl>
    implements _$$CourseDashboardModelImplCopyWith<$Res> {
  __$$CourseDashboardModelImplCopyWithImpl(_$CourseDashboardModelImpl _value,
      $Res Function(_$CourseDashboardModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? course = null,
    Object? studentCount = null,
    Object? openExamCount = null,
    Object? averageFinal = freezed,
    Object? latestResults = null,
  }) {
    return _then(_$CourseDashboardModelImpl(
      course: null == course
          ? _value.course
          : course // ignore: cast_nullable_to_non_nullable
              as CourseModel,
      studentCount: null == studentCount
          ? _value.studentCount
          : studentCount // ignore: cast_nullable_to_non_nullable
              as int,
      openExamCount: null == openExamCount
          ? _value.openExamCount
          : openExamCount // ignore: cast_nullable_to_non_nullable
              as int,
      averageFinal: freezed == averageFinal
          ? _value.averageFinal
          : averageFinal // ignore: cast_nullable_to_non_nullable
              as double?,
      latestResults: null == latestResults
          ? _value._latestResults
          : latestResults // ignore: cast_nullable_to_non_nullable
              as List<ExamResultModel>,
    ));
  }
}

/// @nodoc

class _$CourseDashboardModelImpl
    with DiagnosticableTreeMixin
    implements _CourseDashboardModel {
  const _$CourseDashboardModelImpl(
      {required this.course,
      this.studentCount = 0,
      this.openExamCount = 0,
      this.averageFinal,
      final List<ExamResultModel> latestResults = const <ExamResultModel>[]})
      : _latestResults = latestResults;

  @override
  final CourseModel course;
  @override
  @JsonKey()
  final int studentCount;
  @override
  @JsonKey()
  final int openExamCount;

  /// Mean `stats.finalAverage` of the course students, `null` without stats.
  @override
  final double? averageFinal;
  final List<ExamResultModel> _latestResults;
  @override
  @JsonKey()
  List<ExamResultModel> get latestResults {
    if (_latestResults is EqualUnmodifiableListView) return _latestResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_latestResults);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CourseDashboardModel(course: $course, studentCount: $studentCount, openExamCount: $openExamCount, averageFinal: $averageFinal, latestResults: $latestResults)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CourseDashboardModel'))
      ..add(DiagnosticsProperty('course', course))
      ..add(DiagnosticsProperty('studentCount', studentCount))
      ..add(DiagnosticsProperty('openExamCount', openExamCount))
      ..add(DiagnosticsProperty('averageFinal', averageFinal))
      ..add(DiagnosticsProperty('latestResults', latestResults));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseDashboardModelImpl &&
            (identical(other.course, course) || other.course == course) &&
            (identical(other.studentCount, studentCount) ||
                other.studentCount == studentCount) &&
            (identical(other.openExamCount, openExamCount) ||
                other.openExamCount == openExamCount) &&
            (identical(other.averageFinal, averageFinal) ||
                other.averageFinal == averageFinal) &&
            const DeepCollectionEquality()
                .equals(other._latestResults, _latestResults));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      course,
      studentCount,
      openExamCount,
      averageFinal,
      const DeepCollectionEquality().hash(_latestResults));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseDashboardModelImplCopyWith<_$CourseDashboardModelImpl>
      get copyWith =>
          __$$CourseDashboardModelImplCopyWithImpl<_$CourseDashboardModelImpl>(
              this, _$identity);
}

abstract class _CourseDashboardModel implements CourseDashboardModel {
  const factory _CourseDashboardModel(
      {required final CourseModel course,
      final int studentCount,
      final int openExamCount,
      final double? averageFinal,
      final List<ExamResultModel> latestResults}) = _$CourseDashboardModelImpl;

  @override
  CourseModel get course;
  @override
  int get studentCount;
  @override
  int get openExamCount;
  @override

  /// Mean `stats.finalAverage` of the course students, `null` without stats.
  double? get averageFinal;
  @override
  List<ExamResultModel> get latestResults;
  @override
  @JsonKey(ignore: true)
  _$$CourseDashboardModelImplCopyWith<_$CourseDashboardModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$StudentDetailModel {
  UserAccountModel get student => throw _privateConstructorUsedError;
  StudentStatsModel? get stats => throw _privateConstructorUsedError;
  List<TesteModel> get tests => throw _privateConstructorUsedError;
  List<AttendanceModel> get attendances => throw _privateConstructorUsedError;
  List<DailypointModel> get dailypoints => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $StudentDetailModelCopyWith<StudentDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentDetailModelCopyWith<$Res> {
  factory $StudentDetailModelCopyWith(
          StudentDetailModel value, $Res Function(StudentDetailModel) then) =
      _$StudentDetailModelCopyWithImpl<$Res, StudentDetailModel>;
  @useResult
  $Res call(
      {UserAccountModel student,
      StudentStatsModel? stats,
      List<TesteModel> tests,
      List<AttendanceModel> attendances,
      List<DailypointModel> dailypoints});

  $UserAccountModelCopyWith<$Res> get student;
  $StudentStatsModelCopyWith<$Res>? get stats;
}

/// @nodoc
class _$StudentDetailModelCopyWithImpl<$Res, $Val extends StudentDetailModel>
    implements $StudentDetailModelCopyWith<$Res> {
  _$StudentDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? student = null,
    Object? stats = freezed,
    Object? tests = null,
    Object? attendances = null,
    Object? dailypoints = null,
  }) {
    return _then(_value.copyWith(
      student: null == student
          ? _value.student
          : student // ignore: cast_nullable_to_non_nullable
              as UserAccountModel,
      stats: freezed == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as StudentStatsModel?,
      tests: null == tests
          ? _value.tests
          : tests // ignore: cast_nullable_to_non_nullable
              as List<TesteModel>,
      attendances: null == attendances
          ? _value.attendances
          : attendances // ignore: cast_nullable_to_non_nullable
              as List<AttendanceModel>,
      dailypoints: null == dailypoints
          ? _value.dailypoints
          : dailypoints // ignore: cast_nullable_to_non_nullable
              as List<DailypointModel>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserAccountModelCopyWith<$Res> get student {
    return $UserAccountModelCopyWith<$Res>(_value.student, (value) {
      return _then(_value.copyWith(student: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $StudentStatsModelCopyWith<$Res>? get stats {
    if (_value.stats == null) {
      return null;
    }

    return $StudentStatsModelCopyWith<$Res>(_value.stats!, (value) {
      return _then(_value.copyWith(stats: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StudentDetailModelImplCopyWith<$Res>
    implements $StudentDetailModelCopyWith<$Res> {
  factory _$$StudentDetailModelImplCopyWith(_$StudentDetailModelImpl value,
          $Res Function(_$StudentDetailModelImpl) then) =
      __$$StudentDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {UserAccountModel student,
      StudentStatsModel? stats,
      List<TesteModel> tests,
      List<AttendanceModel> attendances,
      List<DailypointModel> dailypoints});

  @override
  $UserAccountModelCopyWith<$Res> get student;
  @override
  $StudentStatsModelCopyWith<$Res>? get stats;
}

/// @nodoc
class __$$StudentDetailModelImplCopyWithImpl<$Res>
    extends _$StudentDetailModelCopyWithImpl<$Res, _$StudentDetailModelImpl>
    implements _$$StudentDetailModelImplCopyWith<$Res> {
  __$$StudentDetailModelImplCopyWithImpl(_$StudentDetailModelImpl _value,
      $Res Function(_$StudentDetailModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? student = null,
    Object? stats = freezed,
    Object? tests = null,
    Object? attendances = null,
    Object? dailypoints = null,
  }) {
    return _then(_$StudentDetailModelImpl(
      student: null == student
          ? _value.student
          : student // ignore: cast_nullable_to_non_nullable
              as UserAccountModel,
      stats: freezed == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as StudentStatsModel?,
      tests: null == tests
          ? _value._tests
          : tests // ignore: cast_nullable_to_non_nullable
              as List<TesteModel>,
      attendances: null == attendances
          ? _value._attendances
          : attendances // ignore: cast_nullable_to_non_nullable
              as List<AttendanceModel>,
      dailypoints: null == dailypoints
          ? _value._dailypoints
          : dailypoints // ignore: cast_nullable_to_non_nullable
              as List<DailypointModel>,
    ));
  }
}

/// @nodoc

class _$StudentDetailModelImpl
    with DiagnosticableTreeMixin
    implements _StudentDetailModel {
  const _$StudentDetailModelImpl(
      {required this.student,
      this.stats,
      final List<TesteModel> tests = const <TesteModel>[],
      final List<AttendanceModel> attendances = const <AttendanceModel>[],
      final List<DailypointModel> dailypoints = const <DailypointModel>[]})
      : _tests = tests,
        _attendances = attendances,
        _dailypoints = dailypoints;

  @override
  final UserAccountModel student;
  @override
  final StudentStatsModel? stats;
  final List<TesteModel> _tests;
  @override
  @JsonKey()
  List<TesteModel> get tests {
    if (_tests is EqualUnmodifiableListView) return _tests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tests);
  }

  final List<AttendanceModel> _attendances;
  @override
  @JsonKey()
  List<AttendanceModel> get attendances {
    if (_attendances is EqualUnmodifiableListView) return _attendances;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attendances);
  }

  final List<DailypointModel> _dailypoints;
  @override
  @JsonKey()
  List<DailypointModel> get dailypoints {
    if (_dailypoints is EqualUnmodifiableListView) return _dailypoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dailypoints);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StudentDetailModel(student: $student, stats: $stats, tests: $tests, attendances: $attendances, dailypoints: $dailypoints)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StudentDetailModel'))
      ..add(DiagnosticsProperty('student', student))
      ..add(DiagnosticsProperty('stats', stats))
      ..add(DiagnosticsProperty('tests', tests))
      ..add(DiagnosticsProperty('attendances', attendances))
      ..add(DiagnosticsProperty('dailypoints', dailypoints));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentDetailModelImpl &&
            (identical(other.student, student) || other.student == student) &&
            (identical(other.stats, stats) || other.stats == stats) &&
            const DeepCollectionEquality().equals(other._tests, _tests) &&
            const DeepCollectionEquality()
                .equals(other._attendances, _attendances) &&
            const DeepCollectionEquality()
                .equals(other._dailypoints, _dailypoints));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      student,
      stats,
      const DeepCollectionEquality().hash(_tests),
      const DeepCollectionEquality().hash(_attendances),
      const DeepCollectionEquality().hash(_dailypoints));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentDetailModelImplCopyWith<_$StudentDetailModelImpl> get copyWith =>
      __$$StudentDetailModelImplCopyWithImpl<_$StudentDetailModelImpl>(
          this, _$identity);
}

abstract class _StudentDetailModel implements StudentDetailModel {
  const factory _StudentDetailModel(
      {required final UserAccountModel student,
      final StudentStatsModel? stats,
      final List<TesteModel> tests,
      final List<AttendanceModel> attendances,
      final List<DailypointModel> dailypoints}) = _$StudentDetailModelImpl;

  @override
  UserAccountModel get student;
  @override
  StudentStatsModel? get stats;
  @override
  List<TesteModel> get tests;
  @override
  List<AttendanceModel> get attendances;
  @override
  List<DailypointModel> get dailypoints;
  @override
  @JsonKey(ignore: true)
  _$$StudentDetailModelImplCopyWith<_$StudentDetailModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LessonRosterModel {
  LessonModel get lesson => throw _privateConstructorUsedError;
  List<UserAccountModel> get students => throw _privateConstructorUsedError;

  /// studentId -> saved attendance status.
  Map<String, String> get attendances => throw _privateConstructorUsedError;

  /// studentId -> saved daily point.
  Map<String, int> get dailypoints => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LessonRosterModelCopyWith<LessonRosterModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LessonRosterModelCopyWith<$Res> {
  factory $LessonRosterModelCopyWith(
          LessonRosterModel value, $Res Function(LessonRosterModel) then) =
      _$LessonRosterModelCopyWithImpl<$Res, LessonRosterModel>;
  @useResult
  $Res call(
      {LessonModel lesson,
      List<UserAccountModel> students,
      Map<String, String> attendances,
      Map<String, int> dailypoints});

  $LessonModelCopyWith<$Res> get lesson;
}

/// @nodoc
class _$LessonRosterModelCopyWithImpl<$Res, $Val extends LessonRosterModel>
    implements $LessonRosterModelCopyWith<$Res> {
  _$LessonRosterModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lesson = null,
    Object? students = null,
    Object? attendances = null,
    Object? dailypoints = null,
  }) {
    return _then(_value.copyWith(
      lesson: null == lesson
          ? _value.lesson
          : lesson // ignore: cast_nullable_to_non_nullable
              as LessonModel,
      students: null == students
          ? _value.students
          : students // ignore: cast_nullable_to_non_nullable
              as List<UserAccountModel>,
      attendances: null == attendances
          ? _value.attendances
          : attendances // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      dailypoints: null == dailypoints
          ? _value.dailypoints
          : dailypoints // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LessonModelCopyWith<$Res> get lesson {
    return $LessonModelCopyWith<$Res>(_value.lesson, (value) {
      return _then(_value.copyWith(lesson: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LessonRosterModelImplCopyWith<$Res>
    implements $LessonRosterModelCopyWith<$Res> {
  factory _$$LessonRosterModelImplCopyWith(_$LessonRosterModelImpl value,
          $Res Function(_$LessonRosterModelImpl) then) =
      __$$LessonRosterModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {LessonModel lesson,
      List<UserAccountModel> students,
      Map<String, String> attendances,
      Map<String, int> dailypoints});

  @override
  $LessonModelCopyWith<$Res> get lesson;
}

/// @nodoc
class __$$LessonRosterModelImplCopyWithImpl<$Res>
    extends _$LessonRosterModelCopyWithImpl<$Res, _$LessonRosterModelImpl>
    implements _$$LessonRosterModelImplCopyWith<$Res> {
  __$$LessonRosterModelImplCopyWithImpl(_$LessonRosterModelImpl _value,
      $Res Function(_$LessonRosterModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lesson = null,
    Object? students = null,
    Object? attendances = null,
    Object? dailypoints = null,
  }) {
    return _then(_$LessonRosterModelImpl(
      lesson: null == lesson
          ? _value.lesson
          : lesson // ignore: cast_nullable_to_non_nullable
              as LessonModel,
      students: null == students
          ? _value._students
          : students // ignore: cast_nullable_to_non_nullable
              as List<UserAccountModel>,
      attendances: null == attendances
          ? _value._attendances
          : attendances // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      dailypoints: null == dailypoints
          ? _value._dailypoints
          : dailypoints // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ));
  }
}

/// @nodoc

class _$LessonRosterModelImpl
    with DiagnosticableTreeMixin
    implements _LessonRosterModel {
  const _$LessonRosterModelImpl(
      {required this.lesson,
      final List<UserAccountModel> students = const <UserAccountModel>[],
      final Map<String, String> attendances = const <String, String>{},
      final Map<String, int> dailypoints = const <String, int>{}})
      : _students = students,
        _attendances = attendances,
        _dailypoints = dailypoints;

  @override
  final LessonModel lesson;
  final List<UserAccountModel> _students;
  @override
  @JsonKey()
  List<UserAccountModel> get students {
    if (_students is EqualUnmodifiableListView) return _students;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_students);
  }

  /// studentId -> saved attendance status.
  final Map<String, String> _attendances;

  /// studentId -> saved attendance status.
  @override
  @JsonKey()
  Map<String, String> get attendances {
    if (_attendances is EqualUnmodifiableMapView) return _attendances;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_attendances);
  }

  /// studentId -> saved daily point.
  final Map<String, int> _dailypoints;

  /// studentId -> saved daily point.
  @override
  @JsonKey()
  Map<String, int> get dailypoints {
    if (_dailypoints is EqualUnmodifiableMapView) return _dailypoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_dailypoints);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'LessonRosterModel(lesson: $lesson, students: $students, attendances: $attendances, dailypoints: $dailypoints)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'LessonRosterModel'))
      ..add(DiagnosticsProperty('lesson', lesson))
      ..add(DiagnosticsProperty('students', students))
      ..add(DiagnosticsProperty('attendances', attendances))
      ..add(DiagnosticsProperty('dailypoints', dailypoints));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LessonRosterModelImpl &&
            (identical(other.lesson, lesson) || other.lesson == lesson) &&
            const DeepCollectionEquality().equals(other._students, _students) &&
            const DeepCollectionEquality()
                .equals(other._attendances, _attendances) &&
            const DeepCollectionEquality()
                .equals(other._dailypoints, _dailypoints));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      lesson,
      const DeepCollectionEquality().hash(_students),
      const DeepCollectionEquality().hash(_attendances),
      const DeepCollectionEquality().hash(_dailypoints));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LessonRosterModelImplCopyWith<_$LessonRosterModelImpl> get copyWith =>
      __$$LessonRosterModelImplCopyWithImpl<_$LessonRosterModelImpl>(
          this, _$identity);
}

abstract class _LessonRosterModel implements LessonRosterModel {
  const factory _LessonRosterModel(
      {required final LessonModel lesson,
      final List<UserAccountModel> students,
      final Map<String, String> attendances,
      final Map<String, int> dailypoints}) = _$LessonRosterModelImpl;

  @override
  LessonModel get lesson;
  @override
  List<UserAccountModel> get students;
  @override

  /// studentId -> saved attendance status.
  Map<String, String> get attendances;
  @override

  /// studentId -> saved daily point.
  Map<String, int> get dailypoints;
  @override
  @JsonKey(ignore: true)
  _$$LessonRosterModelImplCopyWith<_$LessonRosterModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
