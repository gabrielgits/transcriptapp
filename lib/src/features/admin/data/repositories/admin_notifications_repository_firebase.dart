import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/course_notification_model.dart';
import '../services/admin_notifications_services.dart';
import '../services/admin_write_builders.dart';
import 'admin_notifications_repository.dart';
import 'guard.dart';

class AdminNotificationsRepositoryFirebase implements AdminNotificationsRepository {
  const AdminNotificationsRepositoryFirebase(this._services);

  final AdminNotificationsServices _services;

  @override
  Future<Result<List<CourseNotificationModel>>> getCourseNotifications(String courseId, {int limit = 200}) =>
      guard(() async => (await _services.getCourseNotifications(courseId, limit: limit))
          .map(CourseNotificationModel.fromJson)
          .toList());

  @override
  Future<Result<void>> send({
    required String courseId,
    required List<String> studentIds,
    required String title,
    required String text,
  }) =>
      guard(() => _services.commit(AdminWriteBuilders.notifications(
            courseId: courseId,
            studentIds: studentIds,
            title: title,
            text: text,
            newId: _services.newId,
          )));

  @override
  Future<Result<void>> delete(String id) => guard(() => _services.deleteNotification(id));
}
