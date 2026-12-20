// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_lessons_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$courseLessonsHash() => r'f6925c0e73cb625168bf7692f3c67cd3f96ce19b';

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

/// See also [courseLessons].
@ProviderFor(courseLessons)
const courseLessonsProvider = CourseLessonsFamily();

/// See also [courseLessons].
class CourseLessonsFamily extends Family<AsyncValue<List<LessonModel>>> {
  /// See also [courseLessons].
  const CourseLessonsFamily();

  /// See also [courseLessons].
  CourseLessonsProvider call(
    String courseId,
  ) {
    return CourseLessonsProvider(
      courseId,
    );
  }

  @override
  CourseLessonsProvider getProviderOverride(
    covariant CourseLessonsProvider provider,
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
  String? get name => r'courseLessonsProvider';
}

/// See also [courseLessons].
class CourseLessonsProvider
    extends AutoDisposeFutureProvider<List<LessonModel>> {
  /// See also [courseLessons].
  CourseLessonsProvider(
    String courseId,
  ) : this._internal(
          (ref) => courseLessons(
            ref as CourseLessonsRef,
            courseId,
          ),
          from: courseLessonsProvider,
          name: r'courseLessonsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$courseLessonsHash,
          dependencies: CourseLessonsFamily._dependencies,
          allTransitiveDependencies:
              CourseLessonsFamily._allTransitiveDependencies,
          courseId: courseId,
        );

  CourseLessonsProvider._internal(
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
    FutureOr<List<LessonModel>> Function(CourseLessonsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CourseLessonsProvider._internal(
        (ref) => create(ref as CourseLessonsRef),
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
  AutoDisposeFutureProviderElement<List<LessonModel>> createElement() {
    return _CourseLessonsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CourseLessonsProvider && other.courseId == courseId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, courseId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CourseLessonsRef on AutoDisposeFutureProviderRef<List<LessonModel>> {
  /// The parameter `courseId` of this provider.
  String get courseId;
}

class _CourseLessonsProviderElement
    extends AutoDisposeFutureProviderElement<List<LessonModel>>
    with CourseLessonsRef {
  _CourseLessonsProviderElement(super.provider);

  @override
  String get courseId => (origin as CourseLessonsProvider).courseId;
}

String _$lessonRosterHash() => r'ad87a37dd3568603181ba25c1d37a51491c504c3';

/// A lesson with the students who can be marked and the saved records.
/// Inactive students are only listed when they already have a record.
///
/// Copied from [lessonRoster].
@ProviderFor(lessonRoster)
const lessonRosterProvider = LessonRosterFamily();

/// A lesson with the students who can be marked and the saved records.
/// Inactive students are only listed when they already have a record.
///
/// Copied from [lessonRoster].
class LessonRosterFamily extends Family<AsyncValue<LessonRosterModel>> {
  /// A lesson with the students who can be marked and the saved records.
  /// Inactive students are only listed when they already have a record.
  ///
  /// Copied from [lessonRoster].
  const LessonRosterFamily();

  /// A lesson with the students who can be marked and the saved records.
  /// Inactive students are only listed when they already have a record.
  ///
  /// Copied from [lessonRoster].
  LessonRosterProvider call(
    String lessonId,
  ) {
    return LessonRosterProvider(
      lessonId,
    );
  }

  @override
  LessonRosterProvider getProviderOverride(
    covariant LessonRosterProvider provider,
  ) {
    return call(
      provider.lessonId,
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
  String? get name => r'lessonRosterProvider';
}

/// A lesson with the students who can be marked and the saved records.
/// Inactive students are only listed when they already have a record.
///
/// Copied from [lessonRoster].
class LessonRosterProvider
    extends AutoDisposeFutureProvider<LessonRosterModel> {
  /// A lesson with the students who can be marked and the saved records.
  /// Inactive students are only listed when they already have a record.
  ///
  /// Copied from [lessonRoster].
  LessonRosterProvider(
    String lessonId,
  ) : this._internal(
          (ref) => lessonRoster(
            ref as LessonRosterRef,
            lessonId,
          ),
          from: lessonRosterProvider,
          name: r'lessonRosterProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$lessonRosterHash,
          dependencies: LessonRosterFamily._dependencies,
          allTransitiveDependencies:
              LessonRosterFamily._allTransitiveDependencies,
          lessonId: lessonId,
        );

  LessonRosterProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.lessonId,
  }) : super.internal();

  final String lessonId;

  @override
  Override overrideWith(
    FutureOr<LessonRosterModel> Function(LessonRosterRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LessonRosterProvider._internal(
        (ref) => create(ref as LessonRosterRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        lessonId: lessonId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<LessonRosterModel> createElement() {
    return _LessonRosterProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LessonRosterProvider && other.lessonId == lessonId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, lessonId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin LessonRosterRef on AutoDisposeFutureProviderRef<LessonRosterModel> {
  /// The parameter `lessonId` of this provider.
  String get lessonId;
}

class _LessonRosterProviderElement
    extends AutoDisposeFutureProviderElement<LessonRosterModel>
    with LessonRosterRef {
  _LessonRosterProviderElement(super.provider);

  @override
  String get lessonId => (origin as LessonRosterProvider).lessonId;
}

String _$attendanceSheetHash() => r'b0e71fcd14fc0c63549632c219682350727d28ae';

abstract class _$AttendanceSheet
    extends BuildlessAutoDisposeAsyncNotifier<Map<String, String>> {
  late final String lessonId;

  FutureOr<Map<String, String>> build(
    String lessonId,
  );
}

/// Editable attendance sheet of a lesson: studentId -> 'present' | 'absent'.
/// Students without a saved record default to present.
///
/// Copied from [AttendanceSheet].
@ProviderFor(AttendanceSheet)
const attendanceSheetProvider = AttendanceSheetFamily();

/// Editable attendance sheet of a lesson: studentId -> 'present' | 'absent'.
/// Students without a saved record default to present.
///
/// Copied from [AttendanceSheet].
class AttendanceSheetFamily extends Family<AsyncValue<Map<String, String>>> {
  /// Editable attendance sheet of a lesson: studentId -> 'present' | 'absent'.
  /// Students without a saved record default to present.
  ///
  /// Copied from [AttendanceSheet].
  const AttendanceSheetFamily();

  /// Editable attendance sheet of a lesson: studentId -> 'present' | 'absent'.
  /// Students without a saved record default to present.
  ///
  /// Copied from [AttendanceSheet].
  AttendanceSheetProvider call(
    String lessonId,
  ) {
    return AttendanceSheetProvider(
      lessonId,
    );
  }

  @override
  AttendanceSheetProvider getProviderOverride(
    covariant AttendanceSheetProvider provider,
  ) {
    return call(
      provider.lessonId,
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
  String? get name => r'attendanceSheetProvider';
}

/// Editable attendance sheet of a lesson: studentId -> 'present' | 'absent'.
/// Students without a saved record default to present.
///
/// Copied from [AttendanceSheet].
class AttendanceSheetProvider extends AutoDisposeAsyncNotifierProviderImpl<
    AttendanceSheet, Map<String, String>> {
  /// Editable attendance sheet of a lesson: studentId -> 'present' | 'absent'.
  /// Students without a saved record default to present.
  ///
  /// Copied from [AttendanceSheet].
  AttendanceSheetProvider(
    String lessonId,
  ) : this._internal(
          () => AttendanceSheet()..lessonId = lessonId,
          from: attendanceSheetProvider,
          name: r'attendanceSheetProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$attendanceSheetHash,
          dependencies: AttendanceSheetFamily._dependencies,
          allTransitiveDependencies:
              AttendanceSheetFamily._allTransitiveDependencies,
          lessonId: lessonId,
        );

  AttendanceSheetProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.lessonId,
  }) : super.internal();

  final String lessonId;

  @override
  FutureOr<Map<String, String>> runNotifierBuild(
    covariant AttendanceSheet notifier,
  ) {
    return notifier.build(
      lessonId,
    );
  }

  @override
  Override overrideWith(AttendanceSheet Function() create) {
    return ProviderOverride(
      origin: this,
      override: AttendanceSheetProvider._internal(
        () => create()..lessonId = lessonId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        lessonId: lessonId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<AttendanceSheet, Map<String, String>>
      createElement() {
    return _AttendanceSheetProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AttendanceSheetProvider && other.lessonId == lessonId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, lessonId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin AttendanceSheetRef
    on AutoDisposeAsyncNotifierProviderRef<Map<String, String>> {
  /// The parameter `lessonId` of this provider.
  String get lessonId;
}

class _AttendanceSheetProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<AttendanceSheet,
        Map<String, String>> with AttendanceSheetRef {
  _AttendanceSheetProviderElement(super.provider);

  @override
  String get lessonId => (origin as AttendanceSheetProvider).lessonId;
}

String _$dailypointSheetHash() => r'f8f0f0b53f63ba95ee012a927c05e6f1d1f9e8e8';

abstract class _$DailypointSheet
    extends BuildlessAutoDisposeAsyncNotifier<Map<String, int?>> {
  late final String lessonId;

  FutureOr<Map<String, int?>> build(
    String lessonId,
  );
}

/// Editable daily points of a lesson: studentId -> point (0–20) or `null` (not graded).
///
/// Copied from [DailypointSheet].
@ProviderFor(DailypointSheet)
const dailypointSheetProvider = DailypointSheetFamily();

/// Editable daily points of a lesson: studentId -> point (0–20) or `null` (not graded).
///
/// Copied from [DailypointSheet].
class DailypointSheetFamily extends Family<AsyncValue<Map<String, int?>>> {
  /// Editable daily points of a lesson: studentId -> point (0–20) or `null` (not graded).
  ///
  /// Copied from [DailypointSheet].
  const DailypointSheetFamily();

  /// Editable daily points of a lesson: studentId -> point (0–20) or `null` (not graded).
  ///
  /// Copied from [DailypointSheet].
  DailypointSheetProvider call(
    String lessonId,
  ) {
    return DailypointSheetProvider(
      lessonId,
    );
  }

  @override
  DailypointSheetProvider getProviderOverride(
    covariant DailypointSheetProvider provider,
  ) {
    return call(
      provider.lessonId,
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
  String? get name => r'dailypointSheetProvider';
}

/// Editable daily points of a lesson: studentId -> point (0–20) or `null` (not graded).
///
/// Copied from [DailypointSheet].
class DailypointSheetProvider extends AutoDisposeAsyncNotifierProviderImpl<
    DailypointSheet, Map<String, int?>> {
  /// Editable daily points of a lesson: studentId -> point (0–20) or `null` (not graded).
  ///
  /// Copied from [DailypointSheet].
  DailypointSheetProvider(
    String lessonId,
  ) : this._internal(
          () => DailypointSheet()..lessonId = lessonId,
          from: dailypointSheetProvider,
          name: r'dailypointSheetProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$dailypointSheetHash,
          dependencies: DailypointSheetFamily._dependencies,
          allTransitiveDependencies:
              DailypointSheetFamily._allTransitiveDependencies,
          lessonId: lessonId,
        );

  DailypointSheetProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.lessonId,
  }) : super.internal();

  final String lessonId;

  @override
  FutureOr<Map<String, int?>> runNotifierBuild(
    covariant DailypointSheet notifier,
  ) {
    return notifier.build(
      lessonId,
    );
  }

  @override
  Override overrideWith(DailypointSheet Function() create) {
    return ProviderOverride(
      origin: this,
      override: DailypointSheetProvider._internal(
        () => create()..lessonId = lessonId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        lessonId: lessonId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<DailypointSheet, Map<String, int?>>
      createElement() {
    return _DailypointSheetProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DailypointSheetProvider && other.lessonId == lessonId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, lessonId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin DailypointSheetRef
    on AutoDisposeAsyncNotifierProviderRef<Map<String, int?>> {
  /// The parameter `lessonId` of this provider.
  String get lessonId;
}

class _DailypointSheetProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<DailypointSheet,
        Map<String, int?>> with DailypointSheetRef {
  _DailypointSheetProviderElement(super.provider);

  @override
  String get lessonId => (origin as DailypointSheetProvider).lessonId;
}

String _$lessonsControllerHash() => r'a22bab3d276a0d013513f3c43f6af9edfebff0da';

/// See also [LessonsController].
@ProviderFor(LessonsController)
final lessonsControllerProvider =
    AsyncNotifierProvider<LessonsController, void>.internal(
  LessonsController.new,
  name: r'lessonsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$lessonsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LessonsController = AsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
