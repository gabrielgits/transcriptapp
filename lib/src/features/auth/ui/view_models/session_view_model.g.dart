// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$authUidHash() => r'ebb2731215963bed9872dd3503066f15efe9218f';

/// Firebase Auth uid (`null` when signed out).
///
/// Copied from [authUid].
@ProviderFor(authUid)
final authUidProvider = StreamProvider<String?>.internal(
  authUid,
  name: r'authUidProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$authUidHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AuthUidRef = StreamProviderRef<String?>;
String _$sessionProfileHash() => r'5fa726222b1ef40e01a3c65408df950b7b2cef25';

/// Live `users/{uid}` profile of the signed-in user.
///
/// Copied from [sessionProfile].
@ProviderFor(sessionProfile)
final sessionProfileProvider = StreamProvider<StudentModel?>.internal(
  sessionProfile,
  name: r'sessionProfileProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$sessionProfileHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef SessionProfileRef = StreamProviderRef<StudentModel?>;
String _$sessionHash() => r'fd12b014623feb56a19df624e63d0b7db492811d';

/// Combined session used for routing and to scope every student query.
///
/// Copied from [session].
@ProviderFor(session)
final sessionProvider = Provider<SessionState>.internal(
  session,
  name: r'sessionProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$sessionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef SessionRef = ProviderRef<SessionState>;
String _$currentUidHash() => r'00aa4a312fb0faca41bc266f1888544189eec367';

/// uid of the signed-in user, or `null`.
///
/// Copied from [currentUid].
@ProviderFor(currentUid)
final currentUidProvider = Provider<String?>.internal(
  currentUid,
  name: r'currentUidProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$currentUidHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentUidRef = ProviderRef<String?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
