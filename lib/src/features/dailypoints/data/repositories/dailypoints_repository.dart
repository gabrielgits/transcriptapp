import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/dailypoint_model.dart';
import '../../domain/models/dailypoint_report_model.dart';

abstract class DailypointsRepository {
  Future<Result<List<DailypointModel>>> getListDailypoints(String studentId);
  Future<Result<DailypointReportModel>> getDailypointReport(String studentId);
}
