import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/core/constants.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/auth_view_model.dart';
import 'package:transcriptapp/src/features/config/ui/widgets/locales_widget.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import '../view_models/admin_session_view_model.dart';

/// Top-level sections of the admin area.
enum AdminSection {
  dashboard('/admin', Icons.space_dashboard_outlined, Icons.space_dashboard_rounded),
  courses('/admin/courses', Icons.class_outlined, Icons.class_rounded),
  staff('/admin/staff', Icons.badge_outlined, Icons.badge_rounded, adminOnly: true),
  students('/admin/students', Icons.people_outline_rounded, Icons.people_rounded),
  lessons('/admin/lessons', Icons.event_note_outlined, Icons.event_note_rounded),
  exams('/admin/exams', Icons.quiz_outlined, Icons.quiz_rounded),
  notifications('/admin/notifications', Icons.notifications_none_rounded, Icons.notifications_rounded);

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

/// Width from which the sidebar replaces the floating bottom navigation.
const adminRailBreakpoint = 840.0;

/// True when the admin area uses the mobile layout (bottom navigation).
bool isAdminCompact(BuildContext context) => MediaQuery.sizeOf(context).width < adminRailBreakpoint;

/// Responsive frame of the admin area: white sidebar on wide screens,
/// floating bottom navigation (with a raised "Lessons" button) on narrow ones.
class AdminShell extends ConsumerWidget {
  const AdminShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  /// Sections of the bottom navigation, around the centre button (lessons).
  static const _bottomSections = [AdminSection.dashboard, AdminSection.students, AdminSection.exams];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staff = ref.watch(staffIdentityProvider);
    final sections = AdminSection.visibleFor(staff);
    final current = AdminSection.of(location);
    final parent = adminParentLocation(location);

    return LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth >= adminRailBreakpoint;
      if (wide) {
        return Scaffold(
          backgroundColor: context.palette.background,
          body: Row(
            children: [
              _Sidebar(sections: sections, current: current, staff: staff, onSignOut: () => _signOut(context, ref)),
              Expanded(
                child: Column(
                  children: [
                    _DesktopHeader(section: current, parent: parent),
                    Expanded(child: child),
                  ],
                ),
              ),
            ],
          ),
        );
      }

      final moreSections = [for (final s in sections) if (!_bottomSections.contains(s) && s != AdminSection.lessons) s];
      final bottomIndex = _bottomSections.indexOf(current);
      final selected = bottomIndex >= 0 ? bottomIndex : (current == AdminSection.lessons ? -1 : 3);
      return Scaffold(
        extendBody: true,
        backgroundColor: context.palette.background,
        appBar: AppTopBar(
          title: parent == null ? current.label : null,
          onBack: parent == null ? null : () => context.go(parent),
          showBack: parent != null,
          leading: parent == null ? const _BrandMark(compact: true) : null,
          actions: [
            if (staff != null)
              InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _showMore(context, ref, moreSections, staff),
                child: AppAvatar(name: staff.name, radius: 22),
              ),
          ],
        ),
        body: child,
        bottomNavigationBar: parent != null
            ? null
            : FloatingBottomNav(
                selectedIndex: selected,
                centerIcon: Icons.event_note_rounded,
                centerTooltip: AdminSection.lessons.label,
                centerSelected: current == AdminSection.lessons,
                onCenter: () => context.go(AdminSection.lessons.path),
                onSelected: (i) => i < 3
                    ? context.go(_bottomSections[i].path)
                    : _showMore(context, ref, moreSections, staff),
                items: [
                  for (final s in _bottomSections)
                    BottomNavItem(icon: s.icon, selectedIcon: s.selectedIcon, label: s.shortLabel),
                  BottomNavItem(icon: Icons.grid_view_outlined, selectedIcon: Icons.grid_view_rounded, label: tr('admin.nav.more')),
                ],
              ),
      );
    });
  }

  void _showMore(BuildContext context, WidgetRef ref, List<AdminSection> sections, StaffIdentity? staff) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.page, 0, AppSpacing.page, AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (staff != null) ...[
                _StaffCard(staff: staff, color: context.palette.cardMuted),
                const SizedBox(height: AppSpacing.lg),
              ],
              CardColumn(
                gap: AppSpacing.sm,
                children: [
                  for (final s in sections)
                    SettingsRow(
                      icon: s.selectedIcon,
                      tone: s.tone,
                      label: s.label,
                      onTap: () {
                        Navigator.of(sheet).pop();
                        context.go(s.path);
                      },
                    ),
                  SettingsRow(
                    icon: Icons.translate_rounded,
                    tone: AppTone.purple,
                    label: tr('settings.languages'),
                    onTap: () {
                      Navigator.of(sheet).pop();
                      showLanguageSheet(context);
                    },
                  ),
                  SettingsRow(
                    key: const ValueKey('admin-signout'),
                    icon: Icons.logout_rounded,
                    label: tr('home.signout'),
                    destructive: true,
                    onTap: () {
                      Navigator.of(sheet).pop();
                      _signOut(context, ref);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final confirmed = await showConfirmDialog(
      context: context,
      title: tr('home.signout'),
      content: Text(tr('profile.signoutConfirm')),
      noButton: tr('admin.common.cancel'),
      yesButton: tr('home.signout'),
      destructive: true,
    );
    if (confirmed) await ref.read(authViewModelProvider.notifier).logout();
  }
}

extension AdminSectionStyle on AdminSection {
  /// Short label for the bottom navigation.
  String get shortLabel => tr('admin.navShort.$name');

  AppTone get tone => switch (this) {
        AdminSection.dashboard => AppTone.blue,
        AdminSection.courses => AppTone.orange,
        AdminSection.staff => AppTone.purple,
        AdminSection.students => AppTone.green,
        AdminSection.lessons => AppTone.blue,
        AdminSection.exams => AppTone.pink,
        AdminSection.notifications => AppTone.yellow,
      };
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final logo = Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(gradient: context.palette.heroGradient, borderRadius: AppRadius.smAll),
      child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 22),
    );
    if (compact) return logo;
    return Row(
      children: [
        logo,
        const SizedBox(width: AppSpacing.md),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppConstants.name, style: context.text.titleMedium),
            Text(tr('admin.title'), style: context.text.labelSmall),
          ],
        ),
      ],
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.sections, required this.current, required this.staff, required this.onSignOut});

  final List<AdminSection> sections;
  final AdminSection current;
  final StaffIdentity? staff;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      width: 264,
      decoration: BoxDecoration(color: p.card, border: Border(right: BorderSide(color: p.outline))),
      child: SafeArea(
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.xl, AppSpacing.xl, AppSpacing.xxl),
              child: _BrandMark(),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                children: [
                  for (final s in sections) _SidebarItem(section: s, selected: s == current),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  _SidebarAction(
                    icon: Icons.translate_rounded,
                    label: tr('settings.languages'),
                    onTap: () => showLanguageSheet(context),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (staff != null)
                    _StaffCard(
                      staff: staff!,
                      color: p.cardMuted,
                      trailing: IconButton(
                        key: const ValueKey('admin-signout'),
                        tooltip: tr('home.signout'),
                        icon: Icon(Icons.logout_rounded, color: p.danger),
                        onPressed: onSignOut,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({required this.section, required this.selected});

  final AdminSection section;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: selected ? AppColors.primary : Colors.transparent,
        borderRadius: AppRadius.mdAll,
        child: InkWell(
          borderRadius: AppRadius.mdAll,
          onTap: () => context.go(section.path),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(selected ? section.selectedIcon : section.icon, size: 22, color: selected ? Colors.white : p.muted),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    section.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.labelLarge!.copyWith(
                      color: selected ? Colors.white : p.text,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SidebarAction extends StatelessWidget {
  const _SidebarAction({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: AppRadius.mdAll,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 20, color: context.palette.muted),
            const SizedBox(width: AppSpacing.md),
            Text(label, style: context.text.labelLarge!.copyWith(color: context.palette.muted)),
          ],
        ),
      ),
    );
  }
}

class _StaffCard extends StatelessWidget {
  const _StaffCard({required this.staff, required this.color, this.trailing});

  final StaffIdentity staff;
  final Color color;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.mdAll),
      child: Row(
        children: [
          AppAvatar(name: staff.name, radius: 20),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(staff.name, style: context.text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                StatusPill(label: tr('admin.roles.${staff.role}'), tone: staff.isAdmin ? AppTone.purple : AppTone.blue),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// Section title row shown above the content on wide screens.
class _DesktopHeader extends StatelessWidget {
  const _DesktopHeader({required this.section, required this.parent});

  final AdminSection section;
  final String? parent;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      left: false,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.contentMaxWidth + 56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 24, 28, 4),
            child: Row(
              children: [
                if (parent != null) ...[
                  CircleIconButton(
                    icon: Icons.keyboard_return_rounded,
                    tooltip: tr('admin.common.back'),
                    onPressed: () => context.go(parent!),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(section.label, style: context.text.headlineMedium),
                      Text(tr('admin.sectionHint.${section.name}'), style: context.text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
