import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import '../../domain/models/notification_model.dart';
import '../view_models/notifications_view_model.dart';
import '../widgets/notification_card.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppScaffold(
      title: tr('notifications.title'),
      body: AsyncStateView<List<NotificationModel>>(
        value: ref.watch(getAllNotificationsViewModelProvider),
        errorMessage: errorMessage,
        onRetry: () => ref.invalidate(getAllNotificationsViewModelProvider),
        data: (notifications) => notifications.isEmpty
            ? EmptyState(message: tr('notifications.empty'), icon: Icons.notifications_off_outlined)
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.sm, AppSpacing.page, AppSpacing.xxl),
                itemCount: notifications.length,
                separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                itemBuilder: (_, index) => NotificationCard(
                  key: ValueKey(notifications[index].id),
                  notification: notifications[index],
                ),
              ),
      ),
    );
  }
}
