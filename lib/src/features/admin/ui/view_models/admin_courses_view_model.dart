import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/admin_courses_repository.dart';
import '../../data/repositories/admin_users_repository.dart';
import '../../domain/models/user_account_model.dart';
import 'admin_result.dart';
import 'admin_session_view_model.dart';

part 'admin_courses_view_model.g.dart';

/// Courses the signed-in staff member manages: every course for admins,
/// the courses they teach for teachers.
@Riverpod(keepAlive: true)
Future<List<CourseModel>> staffCourses(Ref ref) async {
  final staff = ref.watch(staffIdentityProvider);
  if (staff == null) return const [];
  final repository = getIt<AdminCoursesRepository>();
  return unwrap(staff.isAdmin ? await repository.getAllCourses() : await repository.getTeacherCourses(staff.uid));
}

/// Course chosen in the header selector (`null` = first course).
@Riverpod(keepAlive: true)
class SelectedCourseId extends _$SelectedCourseId {
  @override
  String? build() {
    // Reset when another staff member signs in.
    ref.watch(staffIdentityProvider.select((s) => s?.uid));
    return null;
  }

  void select(String? courseId) => state = courseId;
}

/// Course used by the course-scoped sections (students, lessons, exams, notifications).
@riverpod
Future<CourseModel?> selectedCourse(Ref ref) async {
  final courses = await ref.watch(staffCoursesProvider.future);
  final id = ref.watch(selectedCourseIdProvider);
  return courses.where((c) => c.id == id).firstOrNull ?? courses.firstOrNull;
}

/// Teachers for the course form's picker (admins only).
@riverpod
Future<List<UserAccountModel>> teacherOptions(Ref ref) async =>
    unwrap(await getIt<AdminUsersRepository>().getTeachers());

@Riverpod(keepAlive: true)
class CoursesController extends _$CoursesController {
  AdminCoursesRepository get _repository => getIt<AdminCoursesRepository>();

  @override
  FutureOr<void> build() {}

  Future<Result<T>> _run<T>(Future<Result<T>> Function() action) async {
    state = const AsyncLoading();
    final result = await action();
    state = const AsyncData(null);
    if (result is Ok) ref.invalidate(staffCoursesProvider);
    return result;
  }

  Future<Result<String>> create({required String name, required String room, UserAccountModel? teacher}) =>
      _run(() => _repository.createCourse(name: name, room: room, teacher: teacher));

  Future<Result<void>> edit({
    required String id,
    required String name,
    required String room,
    bool changeTeacher = false,
    UserAccountModel? teacher,
  }) =>
      _run(() => _repository.updateCourse(
            id: id,
            name: name,
            room: room,
            changeTeacher: changeTeacher,
            teacher: teacher,
          ));

  Future<Result<void>> delete(String id) => _run(() => _repository.deleteCourse(id));
}
