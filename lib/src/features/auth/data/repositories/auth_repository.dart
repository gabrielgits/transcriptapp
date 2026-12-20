import 'dart:typed_data';

import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/course_model.dart';
import '../../domain/models/student_model.dart';
import '../../domain/models/student_score_model.dart';

abstract class AuthRepository {
  /// Emits the signed-in uid, or `null` when signed out.
  Stream<String?> authStateChanges();

  String? get currentUserId;

  /// Live profile of [uid] (with its course); `null` while it does not exist.
  Stream<StudentModel?> watchProfile(String uid);

  /// [login] is a phone number or, when it contains `@`, an e-mail.
  Future<Result<StudentModel>> signIn({
    required String login,
    required String password,
  });

  Future<Result<StudentModel>> signup({
    required String name,
    required String phone,
    required String password,
    required String courseId,
  });

  /// Students cannot reset by e-mail: always fails with `reset-by-teacher`.
  Future<Result<String>> forgotPassword(String login);

  /// Changes the current user's password (re-authenticates first).
  Future<Result<String>> updatePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<Result<String>> logout();

  Future<Result<StudentModel>> profile();

  Future<Result<StudentModel>> updateProfile({required String name});

  /// Uploads a new avatar and stores its URL in the profile.
  Future<Result<String>> updatePhoto({
    required Uint8List bytes,
    required String contentType,
  });

  Future<Result<StudentScoreModel>> getStudentScore(String studentId);

  /// Public course catalogue for the sign-up form.
  Future<Result<List<CourseModel>>> getCourseCatalog();
}
