import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/user_account_model.dart';
import '../view_models/admin_accounts_view_model.dart';
import 'admin_feedback.dart';
import 'password_dialog.dart';

/// Popup with reset password, (de)activate and delete for an account.
/// Activation and deletion are admin-only (rules / `deleteUser`).
class AccountActionsMenu extends ConsumerWidget {
  const AccountActionsMenu({super.key, required this.user, required this.isAdmin, this.selfUid, this.onDeleted});

  final UserAccountModel user;
  final bool isAdmin;
  final String? selfUid;
  final VoidCallback? onDeleted;

  Future<void> _resetPassword(BuildContext context, WidgetRef ref) async {
    final password = await showNewPasswordDialog(context, userName: user.name);
    if (password == null || !context.mounted) return;
    final result = await ref.read(accountsControllerProvider.notifier).resetPassword(uid: user.id, password: password);
    if (context.mounted) showResult(context, result, successKey: 'admin.accounts.passwordReset');
  }

  Future<void> _toggleActive(BuildContext context, WidgetRef ref) async {
    final activate = !user.isActive;
    final ok = await confirmAction(
      context,
      title: tr(activate ? 'admin.accounts.activate' : 'admin.accounts.deactivate'),
      message: tr(
        activate ? 'admin.accounts.activateConfirm' : 'admin.accounts.deactivateConfirm',
        namedArgs: {'name': user.name},
      ),
      destructive: !activate,
    );
    if (!ok || !context.mounted) return;
    final result = await ref.read(accountsControllerProvider.notifier).setActive(user, activate);
    if (context.mounted) showResult(context, result, successKey: 'admin.common.saved');
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await confirmAction(
      context,
      title: tr('admin.accounts.delete'),
      message: tr('admin.accounts.deleteConfirm', namedArgs: {'name': user.name}),
      confirmLabel: tr('admin.common.delete'),
      destructive: true,
    );
    if (!ok || !context.mounted) return;
    final result = await ref.read(accountsControllerProvider.notifier).delete(user);
    if (context.mounted && showResult(context, result, successKey: 'admin.common.deleted')) onDeleted?.call();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSelf = user.id == selfUid;
    return PopupMenuButton<String>(
      tooltip: tr('admin.common.actions'),
      onSelected: (action) => switch (action) {
        'password' => _resetPassword(context, ref),
        'active' => _toggleActive(context, ref),
        'delete' => _delete(context, ref),
        _ => null,
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 'password', child: Text(tr('admin.accounts.resetPassword'))),
        if (isAdmin && !isSelf)
          PopupMenuItem(
            value: 'active',
            child: Text(tr(user.isActive ? 'admin.accounts.deactivate' : 'admin.accounts.activate')),
          ),
        if (isAdmin && !isSelf) PopupMenuItem(value: 'delete', child: Text(tr('admin.common.delete'))),
      ],
    );
  }
}
