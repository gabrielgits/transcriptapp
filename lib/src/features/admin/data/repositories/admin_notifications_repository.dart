import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/course_notification_model.dart';

abstract class AdminNotificationsRepository {
  /// Latest notifications of a course, newest first.
  Future<Result<List<CourseNotificationModel>>> getCourseNotifications(String courseId, {int limit});

  /// Sends one notification per student in [studentIds] (all of [courseId]).
  Future<Result<void>> send({
    required String courseId,
    required List<String> studentIds,
    required String title,
    required String text,
  });

  Future<Result<void>> delete(String id);
}
