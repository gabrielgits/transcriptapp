import 'package:flutter/material.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/helpers.dart';

import '../../domain/models/notification_model.dart';
import 'notification_card.dart';

/// Full notification, shown in a bottom sheet.
class NotificationDetails extends StatelessWidget {
  const NotificationDetails({super.key, required this.notification, required this.title});

  final NotificationModel notification;
  final String title;

  @override
  Widget build(BuildContext context) {
    final (icon, tone) = NotificationCard.styleFor(notification.type);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, 0, AppSpacing.page, AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ToneIcon(icon: icon, tone: tone, size: 48),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.text.titleMedium),
                      Text(
                        dateHelper(date: notification.date.toIso8601String(), format: 'd MMM yyyy • HH:mm'),
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Flexible(child: SingleChildScrollView(child: Text(notification.text, style: context.text.bodyLarge))),
          ],
        ),
      ),
    );
  }
}
