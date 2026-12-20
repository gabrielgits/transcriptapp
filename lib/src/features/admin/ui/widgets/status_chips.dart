import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Small coloured label.
class AdminTag extends StatelessWidget {
  const AdminTag({super.key, required this.label, required this.background, required this.foreground, this.icon});

  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 14, color: foreground), const SizedBox(width: 4)],
          Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: foreground)),
        ],
      ),
    );
  }
}

/// Exam (`pending` / `ongoing` / `finished`) or test (+ `missing`) status.
class StatusTag extends StatelessWidget {
  const StatusTag({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (bg, fg, icon) = switch (status) {
      'pending' => (colors.secondaryContainer, colors.onSecondaryContainer, Icons.schedule),
      'ongoing' => (colors.primaryContainer, colors.onPrimaryContainer, Icons.play_arrow),
      'finished' => (colors.tertiaryContainer, colors.onTertiaryContainer, Icons.check),
      'missing' => (colors.errorContainer, colors.onErrorContainer, Icons.close),
      _ => (colors.surfaceContainerHighest, colors.onSurfaceVariant, Icons.help_outline),
    };
    return AdminTag(label: tr('admin.status.$status'), background: bg, foreground: fg, icon: icon);
  }
}

/// Account `active` / `inactive`.
class AccountStatusTag extends StatelessWidget {
  const AccountStatusTag({super.key, required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AdminTag(
      label: tr(active ? 'admin.accounts.active' : 'admin.accounts.inactive'),
      background: active ? colors.primaryContainer : colors.errorContainer,
      foreground: active ? colors.onPrimaryContainer : colors.onErrorContainer,
    );
  }
}

/// Role `student` / `teacher` / `admin`.
class RoleTag extends StatelessWidget {
  const RoleTag({super.key, required this.role});

  final String role;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AdminTag(
      label: tr('admin.roles.$role'),
      background: role == 'admin' ? colors.tertiaryContainer : colors.secondaryContainer,
      foreground: role == 'admin' ? colors.onTertiaryContainer : colors.onSecondaryContainer,
    );
  }
}
