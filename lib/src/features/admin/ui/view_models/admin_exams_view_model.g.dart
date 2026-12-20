// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_exams_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$courseExamsHash() => r'fb9890290a83a38769ee9889b13097e668f90fde';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [courseExams].
@ProviderFor(courseExams)
const courseExamsProvider = CourseExamsFamily();

/// See also [courseExams].
class CourseExamsFamily extends Family<AsyncValue<List<AdminExamModel>>> {
  /// See also [courseExams].
  const CourseExamsFamily();

  /// See also [courseExams].
  CourseExamsProvider call(
    String courseId,
  ) {
    return CourseExamsProvider(
      courseId,
    );
  }

  @override
  CourseExamsProvider getProviderOverride(
    covariant CourseExamsProvider provider,
  ) {
    return call(
      provider.courseId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'courseExamsProvider';
}

/// See also [courseExams].
class CourseExamsProvider
    extends AutoDisposeFutureProvider<List<AdminExamModel>> {
  /// See also [courseExams].
  CourseExamsProvider(
    String courseId,
  ) : this._internal(
          (ref) => courseExams(
            ref as CourseExamsRef,
            courseId,
          ),
          from: courseExamsProvider,
          name: r'courseExamsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$courseExamsHash,
          dependencies: CourseExamsFamily._dependencies,
          allTransitiveDependencies:
              CourseExamsFamily._allTransitiveDependencies,
          courseId: courseId,
        );

  CourseExamsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.courseId,
  }) : super.internal();

  final String courseId;

  @override
  Override overrideWith(
    FutureOr<List<AdminExamModel>> Function(CourseExamsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CourseExamsProvider._internal(
        (ref) => create(ref as CourseExamsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        courseId: courseId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<AdminExamModel>> createElement() {
    return _CourseExamsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CourseExamsProvider && other.courseId == courseId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, courseId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CourseExamsRef on AutoDisposeFutureProviderRef<List<AdminExamModel>> {
  /// The parameter `courseId` of this provider.
  String get courseId;
}

class _CourseExamsProviderElement
    extends AutoDisposeFutureProviderElement<List<AdminExamModel>>
    with CourseExamsRef {
  _CourseExamsProviderElement(super.provider);

  @override
  String get courseId => (origin as CourseExamsProvider).courseId;
}

String _$adminExamHash() => r'06e91f24af8035811ee3b638bb1fafd5aefd8137';

/// See also [adminExam].
@ProviderFor(adminExam)
const adminExamProvider = AdminExamFamily();

/// See also [adminExam].
class AdminExamFamily extends Family<AsyncValue<AdminExamModel>> {
  /// See also [adminExam].
  const AdminExamFamily();

  /// See also [adminExam].
  AdminExamProvider call(
    String examId,
  ) {
    return AdminExamProvider(
      examId,
    );
  }

  @override
  AdminExamProvider getProviderOverride(
    covariant AdminExamProvider provider,
  ) {
    return call(
      provider.examId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'adminExamProvider';
}

/// See also [adminExam].
class AdminExamProvider extends AutoDisposeFutureProvider<AdminExamModel> {
  /// See also [adminExam].
  AdminExamProvider(
    String examId,
  ) : this._internal(
          (ref) => adminExam(
            ref as AdminExamRef,
            examId,
          ),
          from: adminExamProvider,
          name: r'adminExamProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$adminExamHash,
          dependencies: AdminExamFamily._dependencies,
          allTransitiveDependencies: AdminExamFamily._allTransitiveDependencies,
          examId: examId,
        );

  AdminExamProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.examId,
  }) : super.internal();

  final String examId;

  @override
  Override overrideWith(
    FutureOr<AdminExamModel> Function(AdminExamRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AdminExamProvider._internal(
        (ref) => create(ref as AdminExamRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        examId: examId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<AdminExamModel> createElement() {
    return _AdminExamProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminExamProvider && other.examId == examId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, examId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin AdminExamRef on AutoDisposeFutureProviderRef<AdminExamModel> {
  /// The parameter `examId` of this provider.
  String get examId;
}

class _AdminExamProviderElement
    extends AutoDisposeFutureProviderElement<AdminExamModel> with AdminExamRef {
  _AdminExamProviderElement(super.provider);

  @override
  String get examId => (origin as AdminExamProvider).examId;
}

String _$examResultsHash() => r'768929cff964fa19050493e32f4998ce1b4f0597';

/// Tests of an exam with student names, sorted by name.
///
/// Copied from [examResults].
@ProviderFor(examResults)
const examResultsProvider = ExamResultsFamily();

/// Tests of an exam with student names, sorted by name.
///
/// Copied from [examResults].
class ExamResultsFamily extends Family<AsyncValue<List<ExamResultModel>>> {
  /// Tests of an exam with student names, sorted by name.
  ///
  /// Copied from [examResults].
  const ExamResultsFamily();

  /// Tests of an exam with student names, sorted by name.
  ///
  /// Copied from [examResults].
  ExamResultsProvider call(
    String examId,
  ) {
    return ExamResultsProvider(
      examId,
    );
  }

  @override
  ExamResultsProvider getProviderOverride(
    covariant ExamResultsProvider provider,
  ) {
    return call(
      provider.examId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'examResultsProvider';
}

/// Tests of an exam with student names, sorted by name.
///
/// Copied from [examResults].
class ExamResultsProvider
    extends AutoDisposeFutureProvider<List<ExamResultModel>> {
  /// Tests of an exam with student names, sorted by name.
  ///
  /// Copied from [examResults].
  ExamResultsProvider(
    String examId,
  ) : this._internal(
          (ref) => examResults(
            ref as ExamResultsRef,
            examId,
          ),
          from: examResultsProvider,
          name: r'examResultsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$examResultsHash,
          dependencies: ExamResultsFamily._dependencies,
          allTransitiveDependencies:
              ExamResultsFamily._allTransitiveDependencies,
          examId: examId,
        );

  ExamResultsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.examId,
  }) : super.internal();

  final String examId;

  @override
  Override overrideWith(
    FutureOr<List<ExamResultModel>> Function(ExamResultsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ExamResultsProvider._internal(
        (ref) => create(ref as ExamResultsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        examId: examId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<ExamResultModel>> createElement() {
    return _ExamResultsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExamResultsProvider && other.examId == examId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, examId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ExamResultsRef on AutoDisposeFutureProviderRef<List<ExamResultModel>> {
  /// The parameter `examId` of this provider.
  String get examId;
}

class _ExamResultsProviderElement
    extends AutoDisposeFutureProviderElement<List<ExamResultModel>>
    with ExamResultsRef {
  _ExamResultsProviderElement(super.provider);

  @override
  String get examId => (origin as ExamResultsProvider).examId;
}

String _$testAnswersHash() => r'ca2328b675a8256ad41f4d528c16a2619864367e';

/// See also [testAnswers].
@ProviderFor(testAnswers)
const testAnswersProvider = TestAnswersFamily();

/// See also [testAnswers].
class TestAnswersFamily extends Family<AsyncValue<List<StudentAnswerModel>>> {
  /// See also [testAnswers].
  const TestAnswersFamily();

  /// See also [testAnswers].
  TestAnswersProvider call({
    required String examId,
    required String testId,
  }) {
    return TestAnswersProvider(
      examId: examId,
      testId: testId,
    );
  }

  @override
  TestAnswersProvider getProviderOverride(
    covariant TestAnswersProvider provider,
  ) {
    return call(
      examId: provider.examId,
      testId: provider.testId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'testAnswersProvider';
}

/// See also [testAnswers].
class TestAnswersProvider
    extends AutoDisposeFutureProvider<List<StudentAnswerModel>> {
  /// See also [testAnswers].
  TestAnswersProvider({
    required String examId,
    required String testId,
  }) : this._internal(
          (ref) => testAnswers(
            ref as TestAnswersRef,
            examId: examId,
            testId: testId,
          ),
          from: testAnswersProvider,
          name: r'testAnswersProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$testAnswersHash,
          dependencies: TestAnswersFamily._dependencies,
          allTransitiveDependencies:
              TestAnswersFamily._allTransitiveDependencies,
          examId: examId,
          testId: testId,
        );

  TestAnswersProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.examId,
    required this.testId,
  }) : super.internal();

  final String examId;
  final String testId;

  @override
  Override overrideWith(
    FutureOr<List<StudentAnswerModel>> Function(TestAnswersRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: TestAnswersProvider._internal(
        (ref) => create(ref as TestAnswersRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        examId: examId,
        testId: testId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<StudentAnswerModel>> createElement() {
    return _TestAnswersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TestAnswersProvider &&
        other.examId == examId &&
        other.testId == testId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, examId.hashCode);
    hash = _SystemHash.combine(hash, testId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin TestAnswersRef on AutoDisposeFutureProviderRef<List<StudentAnswerModel>> {
  /// The parameter `examId` of this provider.
  String get examId;

  /// The parameter `testId` of this provider.
  String get testId;
}

class _TestAnswersProviderElement
    extends AutoDisposeFutureProviderElement<List<StudentAnswerModel>>
    with TestAnswersRef {
  _TestAnswersProviderElement(super.provider);

  @override
  String get examId => (origin as TestAnswersProvider).examId;
  @override
  String get testId => (origin as TestAnswersProvider).testId;
}

String _$examQuestionsHash() => r'adcb9417a0cec45273f0d70021f80e3430590458';

abstract class _$ExamQuestions
    extends BuildlessAutoDisposeAsyncNotifier<List<ExamQuestionModel>> {
  late final String examId;

  FutureOr<List<ExamQuestionModel>> build(
    String examId,
  );
}

/// Question editor of an exam (ordered by `order`).
///
/// Copied from [ExamQuestions].
@ProviderFor(ExamQuestions)
const examQuestionsProvider = ExamQuestionsFamily();

/// Question editor of an exam (ordered by `order`).
///
/// Copied from [ExamQuestions].
class ExamQuestionsFamily extends Family<AsyncValue<List<ExamQuestionModel>>> {
  /// Question editor of an exam (ordered by `order`).
  ///
  /// Copied from [ExamQuestions].
  const ExamQuestionsFamily();

  /// Question editor of an exam (ordered by `order`).
  ///
  /// Copied from [ExamQuestions].
  ExamQuestionsProvider call(
    String examId,
  ) {
    return ExamQuestionsProvider(
      examId,
    );
  }

  @override
  ExamQuestionsProvider getProviderOverride(
    covariant ExamQuestionsProvider provider,
  ) {
    return call(
      provider.examId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'examQuestionsProvider';
}

/// Question editor of an exam (ordered by `order`).
///
/// Copied from [ExamQuestions].
class ExamQuestionsProvider extends AutoDisposeAsyncNotifierProviderImpl<
    ExamQuestions, List<ExamQuestionModel>> {
  /// Question editor of an exam (ordered by `order`).
  ///
  /// Copied from [ExamQuestions].
  ExamQuestionsProvider(
    String examId,
  ) : this._internal(
          () => ExamQuestions()..examId = examId,
          from: examQuestionsProvider,
          name: r'examQuestionsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$examQuestionsHash,
          dependencies: ExamQuestionsFamily._dependencies,
          allTransitiveDependencies:
              ExamQuestionsFamily._allTransitiveDependencies,
          examId: examId,
        );

  ExamQuestionsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.examId,
  }) : super.internal();

  final String examId;

  @override
  FutureOr<List<ExamQuestionModel>> runNotifierBuild(
    covariant ExamQuestions notifier,
  ) {
    return notifier.build(
      examId,
    );
  }

  @override
  Override overrideWith(ExamQuestions Function() create) {
    return ProviderOverride(
      origin: this,
      override: ExamQuestionsProvider._internal(
        () => create()..examId = examId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        examId: examId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ExamQuestions,
      List<ExamQuestionModel>> createElement() {
    return _ExamQuestionsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExamQuestionsProvider && other.examId == examId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, examId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ExamQuestionsRef
    on AutoDisposeAsyncNotifierProviderRef<List<ExamQuestionModel>> {
  /// The parameter `examId` of this provider.
  String get examId;
}

class _ExamQuestionsProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<ExamQuestions,
        List<ExamQuestionModel>> with ExamQuestionsRef {
  _ExamQuestionsProviderElement(super.provider);

  @override
  String get examId => (origin as ExamQuestionsProvider).examId;
}

String _$examsControllerHash() => r'a357a09e0313c88650a648e5b0e2683881847e3e';

/// See also [ExamsController].
@ProviderFor(ExamsController)
final examsControllerProvider =
    AsyncNotifierProvider<ExamsController, void>.internal(
  ExamsController.new,
  name: r'examsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$examsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ExamsController = AsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
