// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_notifications_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$courseNotificationsHash() =>
    r'9d8d69efed04caa4691aa90ff713b12c9a41743f';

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

/// See also [courseNotifications].
@ProviderFor(courseNotifications)
const courseNotificationsProvider = CourseNotificationsFamily();

/// See also [courseNotifications].
class CourseNotificationsFamily
    extends Family<AsyncValue<List<CourseNotificationModel>>> {
  /// See also [courseNotifications].
  const CourseNotificationsFamily();

  /// See also [courseNotifications].
  CourseNotificationsProvider call(
    String courseId,
  ) {
    return CourseNotificationsProvider(
      courseId,
    );
  }

  @override
  CourseNotificationsProvider getProviderOverride(
    covariant CourseNotificationsProvider provider,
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
  String? get name => r'courseNotificationsProvider';
}

/// See also [courseNotifications].
class CourseNotificationsProvider
    extends AutoDisposeFutureProvider<List<CourseNotificationModel>> {
  /// See also [courseNotifications].
  CourseNotificationsProvider(
    String courseId,
  ) : this._internal(
          (ref) => courseNotifications(
            ref as CourseNotificationsRef,
            courseId,
          ),
          from: courseNotificationsProvider,
          name: r'courseNotificationsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$courseNotificationsHash,
          dependencies: CourseNotificationsFamily._dependencies,
          allTransitiveDependencies:
              CourseNotificationsFamily._allTransitiveDependencies,
          courseId: courseId,
        );

  CourseNotificationsProvider._internal(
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
    FutureOr<List<CourseNotificationModel>> Function(
            CourseNotificationsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CourseNotificationsProvider._internal(
        (ref) => create(ref as CourseNotificationsRef),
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
  AutoDisposeFutureProviderElement<List<CourseNotificationModel>>
      createElement() {
    return _CourseNotificationsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CourseNotificationsProvider && other.courseId == courseId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, courseId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CourseNotificationsRef
    on AutoDisposeFutureProviderRef<List<CourseNotificationModel>> {
  /// The parameter `courseId` of this provider.
  String get courseId;
}

class _CourseNotificationsProviderElement
    extends AutoDisposeFutureProviderElement<List<CourseNotificationModel>>
    with CourseNotificationsRef {
  _CourseNotificationsProviderElement(super.provider);

  @override
  String get courseId => (origin as CourseNotificationsProvider).courseId;
}

String _$notificationsControllerHash() =>
    r'3a77a3387ac3a67e45cfeba13a09e0389cf9df70';

/// See also [NotificationsController].
@ProviderFor(NotificationsController)
final notificationsControllerProvider =
    AsyncNotifierProvider<NotificationsController, void>.internal(
  NotificationsController.new,
  name: r'notificationsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$notificationsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NotificationsController = AsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
