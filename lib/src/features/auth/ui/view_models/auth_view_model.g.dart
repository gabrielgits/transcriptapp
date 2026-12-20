// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$courseCatalogHash() => r'fff838fb58144c503756c09231afd3bd39b0eed2';

/// Public course catalogue for the sign-up form.
///
/// Copied from [courseCatalog].
@ProviderFor(courseCatalog)
final courseCatalogProvider =
    AutoDisposeFutureProvider<List<CourseModel>>.internal(
  courseCatalog,
  name: r'courseCatalogProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$courseCatalogHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CourseCatalogRef = AutoDisposeFutureProviderRef<List<CourseModel>>;
String _$authViewModelHash() => r'565283c28e588656a8c47871d1fae6c8612e06eb';

/// Auth commands (sign in/up/out, password, profile edits).
///
/// The state only reflects whether a command is running; every command
/// returns its [Result] so the UI can show feedback. The signed-in user is
/// exposed by `sessionProvider`. Kept alive because a successful sign-in/up
/// makes the router leave the screen that started the command.
///
/// Copied from [AuthViewModel].
@ProviderFor(AuthViewModel)
final authViewModelProvider =
    AsyncNotifierProvider<AuthViewModel, void>.internal(
  AuthViewModel.new,
  name: r'authViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuthViewModel = AsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
