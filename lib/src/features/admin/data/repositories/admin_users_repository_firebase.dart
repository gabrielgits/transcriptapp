import 'package:transcriptapp/src/features/attendances/domain/models/attendance_model.dart';
import 'package:transcriptapp/src/features/dailypoints/domain/models/dailypoint_model.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/phone_email.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/admin_views_models.dart';
import '../../domain/models/student_stats_model.dart';
import '../../domain/models/user_account_model.dart';
import '../services/admin_users_services.dart';
import 'admin_users_repository.dart';
import 'guard.dart';

class AdminUsersRepositoryFirebase implements AdminUsersRepository {
  const AdminUsersRepositoryFirebase(this._services);

  final AdminUsersServices _services;

  static const staffRoles = ['teacher', 'admin'];

  static List<UserAccountModel> _byName(List<Map<String, dynamic>> docs) => docs.map(UserAccountModel.fromJson).toList()
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  @override
  Future<Result<List<UserAccountModel>>> getStaff() =>
      guard(() async => _byName(await _services.getUsersByRoles(staffRoles)));

  @override
  Future<Result<List<UserAccountModel>>> getTeachers() =>
      guard(() async => _byName(await _services.getUsersByRoles(const ['teacher'])));

  @override
  Future<Result<List<UserAccountModel>>> getStudents(String courseId) =>
      guard(() async => (await _services.getStudents(courseId)).map(UserAccountModel.fromJson).toList());

  @override
  Future<Result<UserAccountModel>> getUser(String uid) => guard(() async {
        final json = await _services.getUser(uid);
        if (json == null) throw const AppException('not-found', 'User not found.');
        return UserAccountModel.fromJson(json);
      });

  @override
  Future<Result<String>> createStaff({
    required String name,
    required String email,
    required String password,
    required String role,
  }) =>
      guard(() {
        if (!staffRoles.contains(role)) {
          throw AppException('invalid-argument', 'Invalid role "$role".');
        }
        return _services.createUser({
          'role': role,
          'name': name.trim(),
          'email': email.trim().toLowerCase(),
          'password': password,
        });
      });

  @override
  Future<Result<String>> createStudent({
    required String name,
    required String phone,
    required String password,
    required String courseId,
  }) =>
      guard(() {
        if (!isValidPhone(phone)) throw const AppException('invalid-phone', 'Invalid phone.');
        return _services.createUser({
          'role': 'student',
          'name': name.trim(),
          'phone': normalizePhone(phone),
          'password': password,
          'courseId': courseId,
        });
      });

  @override
  Future<Result<void>> resetPassword({required String uid, required String password}) =>
      guard(() => _services.resetPassword(uid, password));

  @override
  Future<Result<void>> setActive({required String uid, required bool active}) =>
      guard(() => _services.updateUser(uid, {'status': active ? 'active' : 'inactive'}));

  @override
  Future<Result<void>> deleteUser(String uid) => guard(() => _services.deleteUser(uid));

  @override
  Future<Result<Map<String, StudentStatsModel>>> getCourseStats(String courseId) => guard(() async {
        final docs = await _services.getCourseStats(courseId);
        return {
          for (final doc in docs) doc['id'] as String: StudentStatsModel.fromJson(doc),
        };
      });

  /// Missing stats docs are reported as `permission-denied` to teachers (the
  /// rule reads `resource.data.courseId`), so both cases mean "no stats yet".
  Future<List<Map<String, dynamic>>?> _stats(String studentId) async {
    try {
      final doc = await _services.getStudentStats(studentId);
      return doc == null ? null : [doc];
    } on AppException catch (e) {
      if (e.code == 'permission-denied') return null;
      rethrow;
    }
  }

  @override
  Future<Result<StudentDetailModel>> getStudentDetail(String studentId) => guard(() async {
        final json = await _services.getUser(studentId);
        if (json == null) throw const AppException('not-found', 'Student not found.');
        final student = UserAccountModel.fromJson(json);
        final courseId = student.courseId;

        final results = await Future.wait([
          _stats(studentId),
          _services.getStudentRecords('tests', studentId: studentId, courseId: courseId),
          _services.getStudentRecords('attendances', studentId: studentId, courseId: courseId),
          _services.getStudentRecords('dailypoints', studentId: studentId, courseId: courseId),
        ]);
        final stats = results[0];
        return StudentDetailModel(
          student: student,
          stats: stats == null ? null : StudentStatsModel.fromJson(stats.first),
          tests: results[1]!.map(TesteModel.fromJson).toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
          attendances: results[2]!.map(AttendanceModel.fromJson).toList()
            ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
          dailypoints: results[3]!.map(DailypointModel.fromJson).toList()
            ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
        );
      });
}
