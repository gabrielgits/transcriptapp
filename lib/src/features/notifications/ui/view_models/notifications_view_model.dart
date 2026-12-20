import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/notifications_repository.dart';
import '../../domain/models/notification_model.dart';

part 'notifications_view_model.g.dart';

/// All notifications of the signed-in student, newest first (live).
@riverpod
Stream<List<NotificationModel>> getAllNotificationsViewModel(Ref ref) {
  final studentId = requireUid(ref);
  return getIt<NotificationsRepository>().watchNotifications(studentId);
}

/// Unread notifications count for the home badge (live).
@riverpod
Stream<int> unreadNotificationsCount(Ref ref) {
  final studentId = ref.watch(currentUidProvider);
  if (studentId == null) return Stream.value(0);
  return getIt<NotificationsRepository>().watchUnreadCount(studentId);
}

@riverpod
class NotificationsViewModel extends _$NotificationsViewModel {
  @override
  FutureOr<void> build() {}

  Future<Result<void>> markAsRead(NotificationModel notification) async {
    if (!notification.isNew) return const Result.ok(null);
    return getIt<NotificationsRepository>().markAsRead(notification.id);
  }
}
