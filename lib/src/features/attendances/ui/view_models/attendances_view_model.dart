import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/attendances_repository.dart';
import '../../domain/models/attendance_model.dart';
import '../../domain/models/attendance_report_model.dart';

part 'attendances_view_model.g.dart';

@riverpod
Future<List<AttendanceModel>> getAllAttendancesViewModel(Ref ref) async {
  final studentId = requireUid(ref);
  final result = await getIt<AttendancesRepository>().getListAttendances(studentId);
  return switch (result) {
    Ok(:final value) => value,
    Error(:final error) => throw error,
  };
}

@riverpod
Future<AttendanceReportModel> getReportAttendancesViewModel(Ref ref) async {
  final studentId = requireUid(ref);
  final result = await getIt<AttendancesRepository>().getAttendanceReport(studentId);
  return switch (result) {
    Ok(:final value) => value,
    Error(:final error) => throw error,
  };
}
