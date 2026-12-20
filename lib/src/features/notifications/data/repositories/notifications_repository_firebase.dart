import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/notification_model.dart';
import '../services/notifications_firebase_services.dart';
import 'notifications_repository.dart';

class NotificationsRepositoryFirebase implements NotificationsRepository {
  const NotificationsRepositoryFirebase(this._services);

  final NotificationsFirebaseServices _services;

  @override
  Stream<List<NotificationModel>> watchNotifications(String studentId) => _services
      .watchNotifications(studentId)
      .map((docs) => docs.map(NotificationModel.fromJson).toList());

  @override
  Stream<int> watchUnreadCount(String studentId) =>
      _services.watchNew(studentId).map((docs) => docs.length);

  @override
  Future<Result<void>> markAsRead(String notificationId) async {
    try {
      await _services.setState(notificationId, 'read');
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
