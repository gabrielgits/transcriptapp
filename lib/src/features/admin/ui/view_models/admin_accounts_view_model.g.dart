// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_accounts_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$staffAccountsHash() => r'e3b5e3d8bb813fb9562d8e0f1adf42b0cd41a632';

/// Teachers and admins (admins only).
///
/// Copied from [staffAccounts].
@ProviderFor(staffAccounts)
final staffAccountsProvider =
    AutoDisposeFutureProvider<List<UserAccountModel>>.internal(
  staffAccounts,
  name: r'staffAccountsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$staffAccountsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef StaffAccountsRef = AutoDisposeFutureProviderRef<List<UserAccountModel>>;
String _$courseStudentsHash() => r'a922ea85000ddb0b3b38f49b6bd1376e7c86ed2c';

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

/// Students of a course, by name.
///
/// Copied from [courseStudents].
@ProviderFor(courseStudents)
const courseStudentsProvider = CourseStudentsFamily();

/// Students of a course, by name.
///
/// Copied from [courseStudents].
class CourseStudentsFamily extends Family<AsyncValue<List<UserAccountModel>>> {
  /// Students of a course, by name.
  ///
  /// Copied from [courseStudents].
  const CourseStudentsFamily();

  /// Students of a course, by name.
  ///
  /// Copied from [courseStudents].
  CourseStudentsProvider call(
    String courseId,
  ) {
    return CourseStudentsProvider(
      courseId,
    );
  }

  @override
  CourseStudentsProvider getProviderOverride(
    covariant CourseStudentsProvider provider,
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
  String? get name => r'courseStudentsProvider';
}

/// Students of a course, by name.
///
/// Copied from [courseStudents].
class CourseStudentsProvider
    extends AutoDisposeFutureProvider<List<UserAccountModel>> {
  /// Students of a course, by name.
  ///
  /// Copied from [courseStudents].
  CourseStudentsProvider(
    String courseId,
  ) : this._internal(
          (ref) => courseStudents(
            ref as CourseStudentsRef,
            courseId,
          ),
          from: courseStudentsProvider,
          name: r'courseStudentsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$courseStudentsHash,
          dependencies: CourseStudentsFamily._dependencies,
          allTransitiveDependencies:
              CourseStudentsFamily._allTransitiveDependencies,
          courseId: courseId,
        );

  CourseStudentsProvider._internal(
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
    FutureOr<List<UserAccountModel>> Function(CourseStudentsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CourseStudentsProvider._internal(
        (ref) => create(ref as CourseStudentsRef),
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
  AutoDisposeFutureProviderElement<List<UserAccountModel>> createElement() {
    return _CourseStudentsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CourseStudentsProvider && other.courseId == courseId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, courseId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CourseStudentsRef
    on AutoDisposeFutureProviderRef<List<UserAccountModel>> {
  /// The parameter `courseId` of this provider.
  String get courseId;
}

class _CourseStudentsProviderElement
    extends AutoDisposeFutureProviderElement<List<UserAccountModel>>
    with CourseStudentsRef {
  _CourseStudentsProviderElement(super.provider);

  @override
  String get courseId => (origin as CourseStudentsProvider).courseId;
}

String _$courseStatsHash() => r'05095249dd716769c31e9e30aecfaccf6e57e7e3';

/// `stats` of a course keyed by studentId.
///
/// Copied from [courseStats].
@ProviderFor(courseStats)
const courseStatsProvider = CourseStatsFamily();

/// `stats` of a course keyed by studentId.
///
/// Copied from [courseStats].
class CourseStatsFamily
    extends Family<AsyncValue<Map<String, StudentStatsModel>>> {
  /// `stats` of a course keyed by studentId.
  ///
  /// Copied from [courseStats].
  const CourseStatsFamily();

  /// `stats` of a course keyed by studentId.
  ///
  /// Copied from [courseStats].
  CourseStatsProvider call(
    String courseId,
  ) {
    return CourseStatsProvider(
      courseId,
    );
  }

  @override
  CourseStatsProvider getProviderOverride(
    covariant CourseStatsProvider provider,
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
  String? get name => r'courseStatsProvider';
}

/// `stats` of a course keyed by studentId.
///
/// Copied from [courseStats].
class CourseStatsProvider
    extends AutoDisposeFutureProvider<Map<String, StudentStatsModel>> {
  /// `stats` of a course keyed by studentId.
  ///
  /// Copied from [courseStats].
  CourseStatsProvider(
    String courseId,
  ) : this._internal(
          (ref) => courseStats(
            ref as CourseStatsRef,
            courseId,
          ),
          from: courseStatsProvider,
          name: r'courseStatsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$courseStatsHash,
          dependencies: CourseStatsFamily._dependencies,
          allTransitiveDependencies:
              CourseStatsFamily._allTransitiveDependencies,
          courseId: courseId,
        );

  CourseStatsProvider._internal(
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
    FutureOr<Map<String, StudentStatsModel>> Function(CourseStatsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CourseStatsProvider._internal(
        (ref) => create(ref as CourseStatsRef),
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
  AutoDisposeFutureProviderElement<Map<String, StudentStatsModel>>
      createElement() {
    return _CourseStatsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CourseStatsProvider && other.courseId == courseId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, courseId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CourseStatsRef
    on AutoDisposeFutureProviderRef<Map<String, StudentStatsModel>> {
  /// The parameter `courseId` of this provider.
  String get courseId;
}

class _CourseStatsProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, StudentStatsModel>>
    with CourseStatsRef {
  _CourseStatsProviderElement(super.provider);

  @override
  String get courseId => (origin as CourseStatsProvider).courseId;
}

String _$studentDetailHash() => r'0e788fe21cb8013bd39838166af02eec3d5f3ab6';

/// See also [studentDetail].
@ProviderFor(studentDetail)
const studentDetailProvider = StudentDetailFamily();

/// See also [studentDetail].
class StudentDetailFamily extends Family<AsyncValue<StudentDetailModel>> {
  /// See also [studentDetail].
  const StudentDetailFamily();

  /// See also [studentDetail].
  StudentDetailProvider call(
    String studentId,
  ) {
    return StudentDetailProvider(
      studentId,
    );
  }

  @override
  StudentDetailProvider getProviderOverride(
    covariant StudentDetailProvider provider,
  ) {
    return call(
      provider.studentId,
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
  String? get name => r'studentDetailProvider';
}

/// See also [studentDetail].
class StudentDetailProvider
    extends AutoDisposeFutureProvider<StudentDetailModel> {
  /// See also [studentDetail].
  StudentDetailProvider(
    String studentId,
  ) : this._internal(
          (ref) => studentDetail(
            ref as StudentDetailRef,
            studentId,
          ),
          from: studentDetailProvider,
          name: r'studentDetailProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$studentDetailHash,
          dependencies: StudentDetailFamily._dependencies,
          allTransitiveDependencies:
              StudentDetailFamily._allTransitiveDependencies,
          studentId: studentId,
        );

  StudentDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.studentId,
  }) : super.internal();

  final String studentId;

  @override
  Override overrideWith(
    FutureOr<StudentDetailModel> Function(StudentDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StudentDetailProvider._internal(
        (ref) => create(ref as StudentDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        studentId: studentId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<StudentDetailModel> createElement() {
    return _StudentDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StudentDetailProvider && other.studentId == studentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, studentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin StudentDetailRef on AutoDisposeFutureProviderRef<StudentDetailModel> {
  /// The parameter `studentId` of this provider.
  String get studentId;
}

class _StudentDetailProviderElement
    extends AutoDisposeFutureProviderElement<StudentDetailModel>
    with StudentDetailRef {
  _StudentDetailProviderElement(super.provider);

  @override
  String get studentId => (origin as StudentDetailProvider).studentId;
}

String _$accountsControllerHash() =>
    r'f29e09b190f88c688b2d0cb22ada98418c86bc20';

/// Account commands (create, reset password, activate, delete).
///
/// Copied from [AccountsController].
@ProviderFor(AccountsController)
final accountsControllerProvider =
    AsyncNotifierProvider<AccountsController, void>.internal(
  AccountsController.new,
  name: r'accountsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$accountsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AccountsController = AsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
