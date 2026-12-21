import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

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
        AdminAddButton(
          key: const ValueKey('staff-add'),
          onPressed: () => showAccountFormDialog(context),
          icon: Icons.person_add_alt_1_rounded,
          label: tr('admin.staff.create'),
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
          return AdminCardList(
            itemCount: visible.length,
            itemBuilder: (context, i) {
              final u = visible[i];
              return ListRowCard(
                leading: AppAvatar(name: u.name, photo: u.photo, radius: 23),
                title: u.name,
                subtitle: u.email,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RoleTag(role: u.role),
                    if (!u.isActive) ...[const SizedBox(width: 6), AccountStatusTag(active: u.isActive)],
                    AccountActionsMenu(user: u, isAdmin: true, selfUid: staff?.uid),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
