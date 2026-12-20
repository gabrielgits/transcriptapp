import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/admin_users_repository.dart';
import '../../domain/models/admin_views_models.dart';
import '../../domain/models/student_stats_model.dart';
import '../../domain/models/user_account_model.dart';
import 'admin_courses_view_model.dart';
import 'admin_dashboard_view_model.dart';
import 'admin_result.dart';

part 'admin_accounts_view_model.g.dart';

/// Teachers and admins (admins only).
@riverpod
Future<List<UserAccountModel>> staffAccounts(Ref ref) async => unwrap(await getIt<AdminUsersRepository>().getStaff());

/// Students of a course, by name.
@riverpod
Future<List<UserAccountModel>> courseStudents(Ref ref, String courseId) async =>
    unwrap(await getIt<AdminUsersRepository>().getStudents(courseId));

/// `stats` of a course keyed by studentId.
@riverpod
Future<Map<String, StudentStatsModel>> courseStats(Ref ref, String courseId) async =>
    unwrap(await getIt<AdminUsersRepository>().getCourseStats(courseId));

@riverpod
Future<StudentDetailModel> studentDetail(Ref ref, String studentId) async =>
    unwrap(await getIt<AdminUsersRepository>().getStudentDetail(studentId));

/// Account commands (create, reset password, activate, delete).
@Riverpod(keepAlive: true)
class AccountsController extends _$AccountsController {
  AdminUsersRepository get _repository => getIt<AdminUsersRepository>();

  @override
  FutureOr<void> build() {}

  Future<Result<T>> _run<T>(Future<Result<T>> Function() action, {String? courseId}) async {
    state = const AsyncLoading();
    final result = await action();
    state = const AsyncData(null);
    if (result is Ok) {
      ref.invalidate(staffAccountsProvider);
      ref.invalidate(teacherOptionsProvider);
      ref.invalidate(studentDetailProvider);
      if (courseId != null) {
        ref.invalidate(courseStudentsProvider(courseId));
        ref.invalidate(courseStatsProvider(courseId));
      } else {
        ref.invalidate(courseStudentsProvider);
      }
      ref.invalidate(adminDashboardProvider);
    }
    return result;
  }

  Future<Result<String>> createStaff({
    required String name,
    required String email,
    required String password,
    required String role,
  }) =>
      _run(() => _repository.createStaff(name: name, email: email, password: password, role: role));

  Future<Result<String>> createStudent({
    required String name,
    required String phone,
    required String password,
    required String courseId,
  }) =>
      _run(
        () => _repository.createStudent(name: name, phone: phone, password: password, courseId: courseId),
        courseId: courseId,
      );

  Future<Result<void>> resetPassword({required String uid, required String password}) =>
      _repository.resetPassword(uid: uid, password: password);

  Future<Result<void>> setActive(UserAccountModel user, bool active) => _run(
        () => _repository.setActive(uid: user.id, active: active),
        courseId: user.isStudent ? user.courseId : null,
      );

  Future<Result<void>> delete(UserAccountModel user) => _run(
        () => _repository.deleteUser(user.id),
        courseId: user.isStudent ? user.courseId : null,
      );
}
