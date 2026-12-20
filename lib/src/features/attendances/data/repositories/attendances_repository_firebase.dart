import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/attendance_model.dart';
import '../../domain/models/attendance_report_model.dart';
import '../services/attendances_firebase_services.dart';
import 'attendances_repository.dart';

class AttendancesRepositoryFirebase implements AttendancesRepository {
  const AttendancesRepositoryFirebase(this._services);

  final AttendancesFirebaseServices _services;

  @override
  Future<Result<List<AttendanceModel>>> getListAttendances(String studentId) async {
    try {
      final docs = await _services.getAttendances(studentId);
      return Result.ok(docs.map(AttendanceModel.fromJson).toList());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<AttendanceReportModel>> getAttendanceReport(String studentId) async {
    try {
      final stats = await _services.getStats(studentId);
      return Result.ok(
        stats == null ? AttendanceReportModel.init() : AttendanceReportModel.fromStats(stats),
      );
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
