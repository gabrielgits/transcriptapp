import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/dailypoint_model.dart';
import '../../domain/models/dailypoint_report_model.dart';
import '../services/dailypoints_firebase_services.dart';
import 'dailypoints_repository.dart';

class DailypointsRepositoryFirebase implements DailypointsRepository {
  const DailypointsRepositoryFirebase(this._services);

  final DailypointsFirebaseServices _services;

  @override
  Future<Result<List<DailypointModel>>> getListDailypoints(String studentId) async {
    try {
      final docs = await _services.getDailypoints(studentId);
      return Result.ok(docs.map(DailypointModel.fromJson).toList());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<DailypointReportModel>> getDailypointReport(String studentId) async {
    try {
      final stats = await _services.getStats(studentId);
      return Result.ok(
        stats == null ? DailypointReportModel.init() : DailypointReportModel.fromStats(stats),
      );
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
