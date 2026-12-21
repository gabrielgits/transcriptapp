import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/score.dart';

/// Exam (`pending` / `ongoing` / `finished`) or test (+ `missing`) status.
class StatusTag extends StatelessWidget {
  const StatusTag({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final (tone, icon) = statusStyle(status);
    return StatusPill(label: tr('admin.status.$status'), tone: tone, icon: icon);
  }
}

/// Account `active` / `inactive`.
class AccountStatusTag extends StatelessWidget {
  const AccountStatusTag({super.key, required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return StatusPill(
      label: tr(active ? 'admin.accounts.active' : 'admin.accounts.inactive'),
      tone: active ? AppTone.green : AppTone.red,
    );
  }
}

/// Role `student` / `teacher` / `admin`.
class RoleTag extends StatelessWidget {
  const RoleTag({super.key, required this.role});

  final String role;

  @override
  Widget build(BuildContext context) {
    return StatusPill(
      label: tr('admin.roles.$role'),
      tone: switch (role) { 'admin' => AppTone.purple, 'teacher' => AppTone.blue, _ => AppTone.neutral },
    );
  }
}
