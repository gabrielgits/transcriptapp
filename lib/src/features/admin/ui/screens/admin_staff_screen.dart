import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/user_account_model.dart';
import '../view_models/admin_accounts_view_model.dart';
import '../view_models/admin_session_view_model.dart';
import '../widgets/account_actions.dart';
import '../widgets/account_form_dialog.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_page.dart';
import '../widgets/status_chips.dart';

/// Teachers and admins (admin only; the route is guarded too).
class AdminStaffScreen extends ConsumerStatefulWidget {
  const AdminStaffScreen({super.key});

  @override
  ConsumerState<AdminStaffScreen> createState() => _AdminStaffScreenState();
}

class _AdminStaffScreenState extends ConsumerState<AdminStaffScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final staff = ref.watch(staffIdentityProvider);
    return AdminPage(
      toolbar: [
        AdminSearchField(onChanged: (q) => setState(() => _query = q)),
        FilledButton.icon(
          key: const ValueKey('staff-add'),
          onPressed: () => showAccountFormDialog(context),
          icon: const Icon(Icons.person_add_alt),
          label: Text(tr('admin.staff.create')),
        ),
      ],
      body: AdminAsyncView<List<UserAccountModel>>(
        value: ref.watch(staffAccountsProvider),
        onRetry: () => ref.invalidate(staffAccountsProvider),
        data: (users) {
          final visible = [
            for (final u in users)
              if (matchesSearch(_query, [u.name, u.email, u.role])) u,
          ];
          if (visible.isEmpty) {
            return AdminEmptyState(
              message: tr(users.isEmpty ? 'admin.staff.empty' : 'admin.common.noMatches'),
              icon: Icons.badge_outlined,
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: visible.length,
            itemBuilder: (context, i) {
              final u = visible[i];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(child: Icon(u.isAdmin ? Icons.admin_panel_settings : Icons.person)),
                  title: Text(u.name),
                  subtitle: Text(u.email),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RoleTag(role: u.role),
                      const SizedBox(width: 6),
                      AccountStatusTag(active: u.isActive),
                      AccountActionsMenu(user: u, isAdmin: true, selfUid: staff?.uid),
                    ],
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
