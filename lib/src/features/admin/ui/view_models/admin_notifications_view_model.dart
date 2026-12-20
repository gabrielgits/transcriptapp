import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../data/repositories/admin_notifications_repository.dart';
import '../../domain/models/course_notification_model.dart';
import 'admin_result.dart';

part 'admin_notifications_view_model.g.dart';

@riverpod
Future<List<CourseNotificationModel>> courseNotifications(Ref ref, String courseId) async =>
    unwrap(await getIt<AdminNotificationsRepository>().getCourseNotifications(courseId));

@Riverpod(keepAlive: true)
class NotificationsController extends _$NotificationsController {
  AdminNotificationsRepository get _repository => getIt<AdminNotificationsRepository>();

  @override
  FutureOr<void> build() {}

  Future<Result<void>> send({
    required String courseId,
    required List<String> studentIds,
    required String title,
    required String text,
  }) async {
    state = const AsyncLoading();
    final result = await _repository.send(courseId: courseId, studentIds: studentIds, title: title, text: text);
    state = const AsyncData(null);
    if (result is Ok) ref.invalidate(courseNotificationsProvider(courseId));
    return result;
  }

  Future<Result<void>> delete(CourseNotificationModel notification) async {
    final result = await _repository.delete(notification.id);
    if (result is Ok) ref.invalidate(courseNotificationsProvider(notification.courseId));
    return result;
  }
}
