// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_courses_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$staffCoursesHash() => r'48f24860074c706e25cd122d1ed12e6886e3a54d';

/// Courses the signed-in staff member manages: every course for admins,
/// the courses they teach for teachers.
///
/// Copied from [staffCourses].
@ProviderFor(staffCourses)
final staffCoursesProvider = FutureProvider<List<CourseModel>>.internal(
  staffCourses,
  name: r'staffCoursesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$staffCoursesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef StaffCoursesRef = FutureProviderRef<List<CourseModel>>;
String _$selectedCourseHash() => r'ca6399c09e2eec21383caced1e48810aee9819aa';

/// Course used by the course-scoped sections (students, lessons, exams, notifications).
///
/// Copied from [selectedCourse].
@ProviderFor(selectedCourse)
final selectedCourseProvider = AutoDisposeFutureProvider<CourseModel?>.internal(
  selectedCourse,
  name: r'selectedCourseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$selectedCourseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef SelectedCourseRef = AutoDisposeFutureProviderRef<CourseModel?>;
String _$teacherOptionsHash() => r'b72a47a76ef58df8c460644331decf006ad3f135';

/// Teachers for the course form's picker (admins only).
///
/// Copied from [teacherOptions].
@ProviderFor(teacherOptions)
final teacherOptionsProvider =
    AutoDisposeFutureProvider<List<UserAccountModel>>.internal(
  teacherOptions,
  name: r'teacherOptionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$teacherOptionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TeacherOptionsRef
    = AutoDisposeFutureProviderRef<List<UserAccountModel>>;
String _$selectedCourseIdHash() => r'4e6ea8315876dbe0f91ec3117fa69066b0eac510';

/// Course chosen in the header selector (`null` = first course).
///
/// Copied from [SelectedCourseId].
@ProviderFor(SelectedCourseId)
final selectedCourseIdProvider =
    NotifierProvider<SelectedCourseId, String?>.internal(
  SelectedCourseId.new,
  name: r'selectedCourseIdProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$selectedCourseIdHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SelectedCourseId = Notifier<String?>;
String _$coursesControllerHash() => r'4dcd8d896fa99b92b2981dd1f4ec3926a2f5cc76';

/// See also [CoursesController].
@ProviderFor(CoursesController)
final coursesControllerProvider =
    AsyncNotifierProvider<CoursesController, void>.internal(
  CoursesController.new,
  name: r'coursesControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$coursesControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CoursesController = AsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
