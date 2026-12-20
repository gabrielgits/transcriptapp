// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getAllNotificationsViewModelHash() =>
    r'b3cbef41faba6bcd4fdfdd2c8a0bcccf64b34e06';

/// All notifications of the signed-in student, newest first (live).
///
/// Copied from [getAllNotificationsViewModel].
@ProviderFor(getAllNotificationsViewModel)
final getAllNotificationsViewModelProvider =
    AutoDisposeStreamProvider<List<NotificationModel>>.internal(
  getAllNotificationsViewModel,
  name: r'getAllNotificationsViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getAllNotificationsViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef GetAllNotificationsViewModelRef
    = AutoDisposeStreamProviderRef<List<NotificationModel>>;
String _$unreadNotificationsCountHash() =>
    r'6e86955b42f873e97c4b1f65825f8fdf03d4da47';

/// Unread notifications count for the home badge (live).
///
/// Copied from [unreadNotificationsCount].
@ProviderFor(unreadNotificationsCount)
final unreadNotificationsCountProvider =
    AutoDisposeStreamProvider<int>.internal(
  unreadNotificationsCount,
  name: r'unreadNotificationsCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$unreadNotificationsCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef UnreadNotificationsCountRef = AutoDisposeStreamProviderRef<int>;
String _$notificationsViewModelHash() =>
    r'f436e455417cb5cfb0fb3dc32792e525fd26fc65';

/// See also [NotificationsViewModel].
@ProviderFor(NotificationsViewModel)
final notificationsViewModelProvider =
    AutoDisposeAsyncNotifierProvider<NotificationsViewModel, void>.internal(
  NotificationsViewModel.new,
  name: r'notificationsViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$notificationsViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NotificationsViewModel = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
