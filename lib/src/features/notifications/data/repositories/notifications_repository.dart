import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/notification_model.dart';

abstract class NotificationsRepository {
  /// All notifications of the student, newest first (live).
  Stream<List<NotificationModel>> watchNotifications(String studentId);

  /// Number of unread (`state == 'new'`) notifications (live).
  Stream<int> watchUnreadCount(String studentId);

  Future<Result<void>> markAsRead(String notificationId);
}
