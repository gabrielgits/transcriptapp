import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

/// Frame of the student area: the five tabs and the floating bottom
/// navigation, whose raised centre button opens the tests.
class StudentShell extends StatelessWidget {
  const StudentShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  /// Branch index of the tests tab (centre button).
  static const testesBranch = 2;

  /// Branch indexes of the side items, in display order.
  static const _branches = [0, 1, 3, 4];

  void _go(int branch) => shell.goBranch(branch, initialLocation: branch == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final current = shell.currentIndex;
    return Scaffold(
      extendBody: true,
      backgroundColor: context.palette.background,
      body: shell,
      bottomNavigationBar: FloatingBottomNav(
        selectedIndex: _branches.indexOf(current),
        onSelected: (i) => _go(_branches[i]),
        centerIcon: Icons.edit_note_rounded,
        centerTooltip: tr('nav.testes'),
        centerSelected: current == testesBranch,
        onCenter: () => _go(testesBranch),
        items: [
          BottomNavItem(icon: Icons.home_outlined, selectedIcon: Icons.home_rounded, label: tr('nav.home')),
          BottomNavItem(icon: Icons.event_available_outlined, selectedIcon: Icons.event_available_rounded, label: tr('nav.attendances')),
          BottomNavItem(icon: Icons.star_outline_rounded, selectedIcon: Icons.star_rounded, label: tr('nav.dailypoints')),
          BottomNavItem(icon: Icons.person_outline_rounded, selectedIcon: Icons.person_rounded, label: tr('nav.profile')),
        ],
      ),
    );
  }
}
