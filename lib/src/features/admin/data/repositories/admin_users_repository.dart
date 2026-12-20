import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/admin_views_models.dart';
import '../../domain/models/student_stats_model.dart';
import '../../domain/models/user_account_model.dart';

abstract class AdminUsersRepository {
  /// Teachers and admins, sorted by name (admins only).
  Future<Result<List<UserAccountModel>>> getStaff();

  /// Active and inactive teachers, sorted by name (admins only).
  Future<Result<List<UserAccountModel>>> getTeachers();

  /// Students of [courseId], sorted by name.
  Future<Result<List<UserAccountModel>>> getStudents(String courseId);

  Future<Result<UserAccountModel>> getUser(String uid);

  /// Creates a teacher or admin (e-mail login). Returns the new uid.
  Future<Result<String>> createStaff({
    required String name,
    required String email,
    required String password,
    required String role,
  });

  /// Creates a student (phone login) in [courseId]. Returns the new uid.
  Future<Result<String>> createStudent({
    required String name,
    required String phone,
    required String password,
    required String courseId,
  });

  Future<Result<void>> resetPassword({required String uid, required String password});

  /// Admins only (rules only let admins update other users).
  Future<Result<void>> setActive({required String uid, required bool active});

  /// Admins only. Deletes the Auth account and the profile.
  Future<Result<void>> deleteUser(String uid);

  /// `stats` of the students of a course, keyed by studentId.
  Future<Result<Map<String, StudentStatsModel>>> getCourseStats(String courseId);

  /// Profile, stats, tests, attendances and daily points of a student.
  Future<Result<StudentDetailModel>> getStudentDetail(String studentId);
}
