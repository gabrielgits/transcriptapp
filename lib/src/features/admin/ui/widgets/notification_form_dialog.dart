import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/user_account_model.dart';
import '../view_models/admin_accounts_view_model.dart';
import '../view_models/admin_notifications_view_model.dart';
import 'admin_feedback.dart';

/// Sends a notification to every active student of [courseId] or to one student.
Future<void> showNotificationFormDialog(BuildContext context, {required String courseId}) {
  return showDialog<void>(context: context, builder: (_) => _NotificationFormDialog(courseId: courseId));
}

class _NotificationFormDialog extends ConsumerStatefulWidget {
  const _NotificationFormDialog({required this.courseId});

  final String courseId;

  @override
  ConsumerState<_NotificationFormDialog> createState() => _NotificationFormDialogState();
}

class _NotificationFormDialogState extends ConsumerState<_NotificationFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _text = TextEditingController();

  /// `null` = all active students of the course.
  String? _studentId;
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    _text.dispose();
    super.dispose();
  }

  Future<void> _submit(List<UserAccountModel> students) async {
    if (!_formKey.currentState!.validate()) return;
    final ids = _studentId == null
        ? [
            for (final s in students)
              if (s.isActive) s.id
          ]
        : [_studentId!];
    if (ids.isEmpty) {
      showAdminSnack(context, tr('admin.students.empty'), error: true);
      return;
    }
    setState(() => _saving = true);
    final result = await ref.read(notificationsControllerProvider.notifier).send(
          courseId: widget.courseId,
          studentIds: ids,
          title: _title.text,
          text: _text.text,
        );
    if (!mounted) return;
    setState(() => _saving = false);
    if (showResult(context, result, successKey: 'admin.notifications.sent')) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final studentsAsync = ref.watch(courseStudentsProvider(widget.courseId));
    final students = studentsAsync.valueOrNull ?? const <UserAccountModel>[];
    return AlertDialog(
      title: Text(tr('admin.notifications.create')),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (studentsAsync.isLoading)
                const LinearProgressIndicator()
              else
                DropdownButtonFormField<String?>(
                  key: const ValueKey('notification-recipient'),
                  initialValue: _studentId,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: tr('admin.notifications.recipient')),
                  items: [
                    DropdownMenuItem(
                      value: null,
                      child: Text(tr('admin.notifications.allStudents', namedArgs: {
                        'n': '${students.where((s) => s.isActive).length}',
                      })),
                    ),
                    for (final s in students)
                      if (s.isActive) DropdownMenuItem(value: s.id, child: Text(s.name)),
                  ],
                  onChanged: (v) => setState(() => _studentId = v),
                ),
              const SizedBox(height: 8),
              TextFormField(
                key: const ValueKey('notification-title'),
                controller: _title,
                maxLength: 128,
                decoration: InputDecoration(labelText: tr('admin.notifications.titleField')),
                validator: (v) => (v ?? '').trim().isEmpty ? tr('admin.validation.required') : null,
              ),
              TextFormField(
                key: const ValueKey('notification-text'),
                controller: _text,
                maxLength: 1000,
                minLines: 3,
                maxLines: 6,
                decoration: InputDecoration(labelText: tr('admin.notifications.text')),
                validator: (v) => (v ?? '').trim().isEmpty ? tr('admin.validation.required') : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: Text(tr('admin.common.cancel')),
        ),
        FilledButton.icon(
          key: const ValueKey('notification-send'),
          onPressed: _saving || studentsAsync.isLoading ? null : () => _submit(students),
          icon: _saving
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.send),
          label: Text(tr('admin.notifications.send')),
        ),
      ],
    );
  }
}
