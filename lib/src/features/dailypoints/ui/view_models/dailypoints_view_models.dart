import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/dailypoints_repository.dart';
import '../../domain/models/dailypoint_model.dart';
import '../../domain/models/dailypoint_report_model.dart';

part 'dailypoints_view_models.g.dart';

@riverpod
Future<List<DailypointModel>> getAllDailypointsViewModel(Ref ref) async {
  final studentId = requireUid(ref);
  final result = await getIt<DailypointsRepository>().getListDailypoints(studentId);
  return switch (result) {
    Ok(:final value) => value,
    Error(:final error) => throw error,
  };
}

@riverpod
Future<DailypointReportModel> getReportDailypointsViewModel(Ref ref) async {
  final studentId = requireUid(ref);
  final result = await getIt<DailypointsRepository>().getDailypointReport(studentId);
  return switch (result) {
    Ok(:final value) => value,
    Error(:final error) => throw error,
  };
}
