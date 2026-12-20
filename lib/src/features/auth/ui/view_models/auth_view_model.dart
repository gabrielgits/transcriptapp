import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/auth_repository.dart';
import '../../domain/models/course_model.dart';
import '../../domain/models/student_model.dart';

part 'auth_view_model.g.dart';

/// Auth commands (sign in/up/out, password, profile edits).
///
/// The state only reflects whether a command is running; every command
/// returns its [Result] so the UI can show feedback. The signed-in user is
/// exposed by `sessionProvider`. Kept alive because a successful sign-in/up
/// makes the router leave the screen that started the command.
@Riverpod(keepAlive: true)
class AuthViewModel extends _$AuthViewModel {
  AuthRepository get _repository => getIt<AuthRepository>();

  @override
  FutureOr<void> build() {}

  Future<Result<T>> _run<T>(Future<Result<T>> Function() action) async {
    state = const AsyncLoading();
    final result = await action();
    state = const AsyncData(null);
    return result;
  }

  Future<Result<StudentModel>> signIn({required String login, required String password}) =>
      _run(() => _repository.signIn(login: login, password: password));

  Future<Result<StudentModel>> signup({
    required String name,
    required String phone,
    required String password,
    required String courseId,
  }) =>
      _run(() => _repository.signup(
            name: name,
            phone: phone,
            password: password,
            courseId: courseId,
          ));

  Future<Result<String>> forgotPassword(String login) => _repository.forgotPassword(login);

  Future<Result<String>> logout() => _run(_repository.logout);

  Future<Result<String>> changePassword({
    required String oldPassword,
    required String newPassword,
  }) =>
      _run(() => _repository.updatePassword(oldPassword: oldPassword, newPassword: newPassword));

  Future<Result<StudentModel>> updateName(String name) =>
      _run(() => _repository.updateProfile(name: name));

  Future<Result<String>> updatePhoto({required Uint8List bytes, required String contentType}) =>
      _run(() => _repository.updatePhoto(bytes: bytes, contentType: contentType));
}

/// Public course catalogue for the sign-up form.
@riverpod
Future<List<CourseModel>> courseCatalog(Ref ref) async {
  final result = await getIt<AuthRepository>().getCourseCatalog();
  return switch (result) {
    Ok(:final value) => value,
    Error(:final error) => throw error,
  };
}
