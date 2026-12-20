import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/auth_view_model.dart';

import '../view_models/admin_session_view_model.dart';

/// Top-level sections of the admin area.
enum AdminSection {
  dashboard('/admin', Icons.space_dashboard_outlined, Icons.space_dashboard),
  courses('/admin/courses', Icons.class_outlined, Icons.class_),
  staff('/admin/staff', Icons.badge_outlined, Icons.badge, adminOnly: true),
  students('/admin/students', Icons.people_outline, Icons.people),
  lessons('/admin/lessons', Icons.event_note_outlined, Icons.event_note),
  exams('/admin/exams', Icons.quiz_outlined, Icons.quiz),
  notifications('/admin/notifications', Icons.notifications_outlined, Icons.notifications);

  const AdminSection(this.path, this.icon, this.selectedIcon, {this.adminOnly = false});

  final String path;
  final IconData icon;
  final IconData selectedIcon;
  final bool adminOnly;

  String get label => tr('admin.nav.$name');

  /// Section owning [location] (longest matching prefix).
  static AdminSection of(String location) {
    var best = AdminSection.dashboard;
    for (final s in values) {
      if ((location == s.path || location.startsWith('${s.path}/')) && s.path.length > best.path.length) {
        best = s;
      }
    }
    return best;
  }

  static List<AdminSection> visibleFor(StaffIdentity? staff) => [
        for (final s in values)
          if (!s.adminOnly || (staff?.isAdmin ?? false)) s
      ];
}

/// Parent route of a detail [location], or `null` for a section root.
String? adminParentLocation(String location) {
  final segments = Uri.parse(location).pathSegments.where((s) => s.isNotEmpty).toList();
  if (segments.length <= 2) return null;
  final drop = segments.length >= 4 && segments[segments.length - 2] == 'tests' ? 2 : 1;
  return '/${segments.sublist(0, segments.length - drop).join('/')}';
}

/// Width from which the navigation rail replaces the drawer.
const adminRailBreakpoint = 840.0;

/// Responsive frame of the admin area: navigation rail on wide screens,
/// drawer on narrow ones, header with the signed-in staff member and sign-out.
class AdminShell extends ConsumerWidget {
  const AdminShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staff = ref.watch(staffIdentityProvider);
    final sections = AdminSection.visibleFor(staff);
    final current = AdminSection.of(location);
    final selectedIndex = sections.indexOf(current);
    final parent = adminParentLocation(location);

    return LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth >= adminRailBreakpoint;
      return Scaffold(
        appBar: AppBar(
          leading: parent != null
              ? IconButton(
                  tooltip: tr('admin.common.back'),
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => context.go(parent),
                )
              : null,
          automaticallyImplyLeading: !wide,
          title: Text(current.label),
          actions: [
            if (staff != null) _StaffBadge(staff: staff, compact: !wide),
            IconButton(
              key: const ValueKey('admin-signout'),
              tooltip: tr('home.signout'),
              icon: const Icon(Icons.logout),
              onPressed: () => _signOut(context, ref),
            ),
            const SizedBox(width: 8),
          ],
        ),
        drawer: wide
            ? null
            : NavigationDrawer(
                selectedIndex: selectedIndex < 0 ? null : selectedIndex,
                onDestinationSelected: (i) {
                  Navigator.of(context).pop();
                  context.go(sections[i].path);
                },
                children: [
                  if (staff != null) _DrawerHeader(staff: staff),
                  for (final s in sections)
                    NavigationDrawerDestination(
                      icon: Icon(s.icon),
                      selectedIcon: Icon(s.selectedIcon),
                      label: Text(s.label),
                    ),
                ],
              ),
        body: wide
            ? Row(
                children: [
                  NavigationRail(
                    extended: constraints.maxWidth >= 1200,
                    minExtendedWidth: 220,
                    selectedIndex: selectedIndex < 0 ? null : selectedIndex,
                    labelType: constraints.maxWidth >= 1200 ? null : NavigationRailLabelType.all,
                    onDestinationSelected: (i) => context.go(sections[i].path),
                    destinations: [
                      for (final s in sections)
                        NavigationRailDestination(
                          icon: Icon(s.icon),
                          selectedIcon: Icon(s.selectedIcon),
                          label: Text(s.label),
                        ),
                    ],
                  ),
                  const VerticalDivider(width: 1),
                  Expanded(child: child),
                ],
              )
            : child,
      );
    });
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    await ref.read(authViewModelProvider.notifier).logout();
  }
}

class _StaffBadge extends StatelessWidget {
  const _StaffBadge({required this.staff, required this.compact});

  final StaffIdentity staff;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final avatar = _Initials(name: staff.name);
    if (compact) {
      return Tooltip(message: '${staff.name} · ${tr('admin.roles.${staff.role}')}', child: avatar);
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          avatar,
          const SizedBox(width: 8),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(staff.name, style: text.titleSmall),
              Text(tr('admin.roles.${staff.role}'), style: text.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}

class _DrawerHeader extends StatelessWidget {
  const _DrawerHeader({required this.staff});

  final StaffIdentity staff;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 24, 16, 16),
      child: Row(
        children: [
          _Initials(name: staff.name),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(staff.name, style: text.titleSmall, overflow: TextOverflow.ellipsis),
                Text(staff.email, style: text.bodySmall, overflow: TextOverflow.ellipsis),
                Text(tr('admin.roles.${staff.role}'), style: text.labelSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Initials extends StatelessWidget {
  const _Initials({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    final initials = parts.isEmpty ? '?' : (parts.first[0] + (parts.length > 1 ? parts.last[0] : '')).toUpperCase();
    final colors = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: 18,
      backgroundColor: colors.primaryContainer,
      foregroundColor: colors.onPrimaryContainer,
      child: Text(initials, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
    );
  }
}
