import 'dart:typed_data';

import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/course_model.dart';
import '../../domain/models/student_model.dart';
import '../../domain/models/student_score_model.dart';
import '../services/auth_firebase_services.dart';
import 'auth_repository.dart';

class AuthRepositoryFirebase implements AuthRepository {
  AuthRepositoryFirebase(this._services);

  final AuthFirebaseServices _services;

  @override
  Stream<String?> authStateChanges() => _services.authStateChanges();

  @override
  String? get currentUserId => _services.currentUserId;

  @override
  Stream<StudentModel?> watchProfile(String uid) => _services
      .watchUser(uid)
      .asyncMap((json) => json == null ? null : _toStudent(json));

  Future<StudentModel> _toStudent(Map<String, dynamic> json) async {
    final courseId = (json['courseId'] as String?) ?? '';
    final course = await _services.getCourse(courseId);
    return StudentModel.fromJson({
      ...json,
      'course': {...?course, 'id': courseId},
    });
  }

  Future<StudentModel> _loadProfile(String uid) async {
    final json = await _services.getUser(uid);
    if (json == null) {
      throw const AppException('profile-not-found', 'Profile not found.');
    }
    return _toStudent(json);
  }

  @override
  Future<Result<StudentModel>> signIn({
    required String login,
    required String password,
  }) async {
    try {
      final uid = await _services.signIn(login: login, password: password);
      try {
        return Result.ok(await _loadProfile(uid));
      } on Exception {
        await _services.signOut();
        rethrow;
      }
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<StudentModel>> signup({
    required String name,
    required String phone,
    required String password,
    required String courseId,
  }) async {
    try {
      final uid = await _services.signupStudent(
        name: name,
        phone: phone,
        password: password,
        courseId: courseId,
      );
      return Result.ok(await _loadProfile(uid));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<String>> forgotPassword(String login) async {
    return const Result.error(
      AppException('reset-by-teacher', 'Ask your teacher to reset your password.'),
    );
  }

  @override
  Future<Result<String>> updatePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      await _services.updatePassword(oldPassword: oldPassword, newPassword: newPassword);
      return const Result.ok('changed');
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<String>> logout() async {
    try {
      await _services.signOut();
      return const Result.ok('logout');
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<StudentModel>> profile() async {
    try {
      final uid = currentUserId;
      if (uid == null) throw const AppException('unauthenticated', 'Sign in required.');
      return Result.ok(await _loadProfile(uid));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<StudentModel>> updateProfile({required String name}) async {
    try {
      await _services.updateProfile(name: name);
      return profile();
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<String>> updatePhoto({
    required Uint8List bytes,
    required String contentType,
  }) async {
    try {
      final url = await _services.uploadAvatar(bytes, contentType: contentType);
      await _services.updateProfile(photo: url);
      return Result.ok(url);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<StudentScoreModel>> getStudentScore(String studentId) async {
    try {
      final stats = await _services.getStats(studentId);
      return Result.ok(
        stats == null ? StudentScoreModel.init() : StudentScoreModel.fromJson(stats),
      );
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<List<CourseModel>>> getCourseCatalog() async {
    try {
      final docs = await _services.getCourseCatalog();
      return Result.ok(docs.map(CourseModel.fromJson).toList());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
