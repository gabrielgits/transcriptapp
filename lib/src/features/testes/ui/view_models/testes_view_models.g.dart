// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testes_view_models.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getAllTestesViewModelHash() =>
    r'2316d208b0df20e208b89ef34e82f28062887872';

/// See also [getAllTestesViewModel].
@ProviderFor(getAllTestesViewModel)
final getAllTestesViewModelProvider =
    AutoDisposeFutureProvider<List<TesteModel>>.internal(
  getAllTestesViewModel,
  name: r'getAllTestesViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getAllTestesViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef GetAllTestesViewModelRef
    = AutoDisposeFutureProviderRef<List<TesteModel>>;
String _$getReportTestesViewModelHash() =>
    r'06264122c8c0703ebfdda3fa8f4c75a6ff950e85';

/// See also [getReportTestesViewModel].
@ProviderFor(getReportTestesViewModel)
final getReportTestesViewModelProvider =
    AutoDisposeFutureProvider<TesteReportModel>.internal(
  getReportTestesViewModel,
  name: r'getReportTestesViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getReportTestesViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef GetReportTestesViewModelRef
    = AutoDisposeFutureProviderRef<TesteReportModel>;
String _$startTesteViewModelHash() =>
    r'eb1cfcd53464dfdd2408196c9525f2b7ab5398f5';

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

/// Calls `startTest` once per screen visit (questions + countdown data).
///
/// Copied from [startTesteViewModel].
@ProviderFor(startTesteViewModel)
const startTesteViewModelProvider = StartTesteViewModelFamily();

/// Calls `startTest` once per screen visit (questions + countdown data).
///
/// Copied from [startTesteViewModel].
class StartTesteViewModelFamily extends Family<AsyncValue<TestePlayModel>> {
  /// Calls `startTest` once per screen visit (questions + countdown data).
  ///
  /// Copied from [startTesteViewModel].
  const StartTesteViewModelFamily();

  /// Calls `startTest` once per screen visit (questions + countdown data).
  ///
  /// Copied from [startTesteViewModel].
  StartTesteViewModelProvider call({
    required String testeId,
  }) {
    return StartTesteViewModelProvider(
      testeId: testeId,
    );
  }

  @override
  StartTesteViewModelProvider getProviderOverride(
    covariant StartTesteViewModelProvider provider,
  ) {
    return call(
      testeId: provider.testeId,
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
  String? get name => r'startTesteViewModelProvider';
}

/// Calls `startTest` once per screen visit (questions + countdown data).
///
/// Copied from [startTesteViewModel].
class StartTesteViewModelProvider
    extends AutoDisposeFutureProvider<TestePlayModel> {
  /// Calls `startTest` once per screen visit (questions + countdown data).
  ///
  /// Copied from [startTesteViewModel].
  StartTesteViewModelProvider({
    required String testeId,
  }) : this._internal(
          (ref) => startTesteViewModel(
            ref as StartTesteViewModelRef,
            testeId: testeId,
          ),
          from: startTesteViewModelProvider,
          name: r'startTesteViewModelProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$startTesteViewModelHash,
          dependencies: StartTesteViewModelFamily._dependencies,
          allTransitiveDependencies:
              StartTesteViewModelFamily._allTransitiveDependencies,
          testeId: testeId,
        );

  StartTesteViewModelProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.testeId,
  }) : super.internal();

  final String testeId;

  @override
  Override overrideWith(
    FutureOr<TestePlayModel> Function(StartTesteViewModelRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StartTesteViewModelProvider._internal(
        (ref) => create(ref as StartTesteViewModelRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        testeId: testeId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<TestePlayModel> createElement() {
    return _StartTesteViewModelProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StartTesteViewModelProvider && other.testeId == testeId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, testeId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin StartTesteViewModelRef on AutoDisposeFutureProviderRef<TestePlayModel> {
  /// The parameter `testeId` of this provider.
  String get testeId;
}

class _StartTesteViewModelProviderElement
    extends AutoDisposeFutureProviderElement<TestePlayModel>
    with StartTesteViewModelRef {
  _StartTesteViewModelProviderElement(super.provider);

  @override
  String get testeId => (origin as StartTesteViewModelProvider).testeId;
}

String _$studentAnswersViewModelHash() =>
    r'af35e7048cd5512cee1e517cda0b260795e1a776';

/// Corrected answers; fails with `permission-denied` until the exam is closed.
///
/// Copied from [studentAnswersViewModel].
@ProviderFor(studentAnswersViewModel)
const studentAnswersViewModelProvider = StudentAnswersViewModelFamily();

/// Corrected answers; fails with `permission-denied` until the exam is closed.
///
/// Copied from [studentAnswersViewModel].
class StudentAnswersViewModelFamily
    extends Family<AsyncValue<List<StudentAnswerModel>>> {
  /// Corrected answers; fails with `permission-denied` until the exam is closed.
  ///
  /// Copied from [studentAnswersViewModel].
  const StudentAnswersViewModelFamily();

  /// Corrected answers; fails with `permission-denied` until the exam is closed.
  ///
  /// Copied from [studentAnswersViewModel].
  StudentAnswersViewModelProvider call({
    required String testeId,
  }) {
    return StudentAnswersViewModelProvider(
      testeId: testeId,
    );
  }

  @override
  StudentAnswersViewModelProvider getProviderOverride(
    covariant StudentAnswersViewModelProvider provider,
  ) {
    return call(
      testeId: provider.testeId,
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
  String? get name => r'studentAnswersViewModelProvider';
}

/// Corrected answers; fails with `permission-denied` until the exam is closed.
///
/// Copied from [studentAnswersViewModel].
class StudentAnswersViewModelProvider
    extends AutoDisposeFutureProvider<List<StudentAnswerModel>> {
  /// Corrected answers; fails with `permission-denied` until the exam is closed.
  ///
  /// Copied from [studentAnswersViewModel].
  StudentAnswersViewModelProvider({
    required String testeId,
  }) : this._internal(
          (ref) => studentAnswersViewModel(
            ref as StudentAnswersViewModelRef,
            testeId: testeId,
          ),
          from: studentAnswersViewModelProvider,
          name: r'studentAnswersViewModelProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$studentAnswersViewModelHash,
          dependencies: StudentAnswersViewModelFamily._dependencies,
          allTransitiveDependencies:
              StudentAnswersViewModelFamily._allTransitiveDependencies,
          testeId: testeId,
        );

  StudentAnswersViewModelProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.testeId,
  }) : super.internal();

  final String testeId;

  @override
  Override overrideWith(
    FutureOr<List<StudentAnswerModel>> Function(
            StudentAnswersViewModelRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StudentAnswersViewModelProvider._internal(
        (ref) => create(ref as StudentAnswersViewModelRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        testeId: testeId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<StudentAnswerModel>> createElement() {
    return _StudentAnswersViewModelProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StudentAnswersViewModelProvider && other.testeId == testeId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, testeId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin StudentAnswersViewModelRef
    on AutoDisposeFutureProviderRef<List<StudentAnswerModel>> {
  /// The parameter `testeId` of this provider.
  String get testeId;
}

class _StudentAnswersViewModelProviderElement
    extends AutoDisposeFutureProviderElement<List<StudentAnswerModel>>
    with StudentAnswersViewModelRef {
  _StudentAnswersViewModelProviderElement(super.provider);

  @override
  String get testeId => (origin as StudentAnswersViewModelProvider).testeId;
}

String _$testesViewModelHash() => r'3994e0cbbfaf3c65bf9ecc1e970f5e3706f8827d';

/// See also [TestesViewModel].
@ProviderFor(TestesViewModel)
final testesViewModelProvider =
    AutoDisposeAsyncNotifierProvider<TestesViewModel, void>.internal(
  TestesViewModel.new,
  name: r'testesViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$testesViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TestesViewModel = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
