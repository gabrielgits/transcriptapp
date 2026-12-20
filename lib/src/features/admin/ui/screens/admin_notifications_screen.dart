import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';

import '../../domain/models/course_notification_model.dart';
import '../view_models/admin_accounts_view_model.dart';
import '../view_models/admin_notifications_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_feedback.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';
import '../widgets/course_selector.dart';
import '../widgets/notification_form_dialog.dart';

class AdminNotificationsScreen extends StatelessWidget {
  const AdminNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CourseScopedView(builder: (context, course) => _NotificationsList(course: course));
  }
}

class _NotificationsList extends ConsumerStatefulWidget {
  const _NotificationsList({required this.course});

  final CourseModel course;

  @override
  ConsumerState<_NotificationsList> createState() => _NotificationsListState();
}

class _NotificationsListState extends ConsumerState<_NotificationsList> {
  String _query = '';

  Future<void> _delete(CourseNotificationModel n) async {
    final ok = await confirmAction(
      context,
      title: tr('admin.notifications.delete'),
      message: tr('admin.notifications.deleteConfirm'),
      confirmLabel: tr('admin.common.delete'),
      destructive: true,
    );
    if (!ok || !mounted) return;
    final result = await ref.read(notificationsControllerProvider.notifier).delete(n);
    if (mounted) showResult(context, result, successKey: 'admin.common.deleted');
  }

  @override
  Widget build(BuildContext context) {
    final courseId = widget.course.id;
    final students = ref.watch(courseStudentsProvider(courseId)).valueOrNull ?? const [];
    final names = {for (final s in students) s.id: s.name};
    return AdminPage(
      toolbar: [
        const CourseSelector(),
        AdminSearchField(onChanged: (q) => setState(() => _query = q)),
        FilledButton.icon(
          key: const ValueKey('notification-add'),
          onPressed: () => showNotificationFormDialog(context, courseId: courseId),
          icon: const Icon(Icons.send),
          label: Text(tr('admin.notifications.create')),
        ),
      ],
      body: AdminAsyncView<List<CourseNotificationModel>>(
        value: ref.watch(courseNotificationsProvider(courseId)),
        onRetry: () => ref.invalidate(courseNotificationsProvider(courseId)),
        data: (items) {
          final visible = [
            for (final n in items)
              if (matchesSearch(_query, [n.title, n.text, names[n.studentId] ?? ''])) n,
          ];
          if (visible.isEmpty) {
            return AdminEmptyState(
              message: tr(items.isEmpty ? 'admin.notifications.empty' : 'admin.common.noMatches'),
              icon: Icons.notifications_none,
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: visible.length,
            itemBuilder: (context, i) {
              final n = visible[i];
              return Card(
                child: ListTile(
                  leading: Icon(n.isRead ? Icons.mark_email_read_outlined : Icons.mark_email_unread_outlined),
                  title: Text(n.title),
                  subtitle: Text(
                    '${names[n.studentId] ?? n.studentId} · ${formatAdminDateTime(context, n.date)}\n${n.text}',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    tooltip: tr('admin.common.delete'),
                    onPressed: () => _delete(n),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
