import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/auth_repository.dart';
import '../../domain/models/student_score_model.dart';
import 'session_view_model.dart';

part 'student_score_view_model.g.dart';

@riverpod
Future<StudentScoreModel> studentScoreViewModel(Ref ref) async {
  final studentId = requireUid(ref);
  final result = await getIt<AuthRepository>().getStudentScore(studentId);
  return switch (result) {
    Ok(:final value) => value,
    Error(:final error) => throw error,
  };
}
