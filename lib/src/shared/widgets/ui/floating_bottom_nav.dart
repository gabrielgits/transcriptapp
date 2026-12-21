import 'package:flutter/material.dart';

import '../../design/app_colors.dart';
import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';

class BottomNavItem {
  const BottomNavItem({required this.icon, required this.selectedIcon, required this.label, this.badge = 0});

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final int badge;
}

/// Floating white bottom navigation with a raised round centre button.
/// [items] must have an even length; the centre button sits in the middle.
class FloatingBottomNav extends StatelessWidget {
  const FloatingBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    required this.centerIcon,
    required this.onCenter,
    this.centerSelected = false,
    this.centerTooltip,
  });

  final List<BottomNavItem> items;

  /// Index into [items]; -1 when the centre is active.
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final IconData centerIcon;
  final VoidCallback onCenter;
  final bool centerSelected;
  final String? centerTooltip;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final half = items.length ~/ 2;
    Widget item(int i) => Expanded(child: _NavItem(item: items[i], selected: i == selectedIndex, onTap: () => onSelected(i)));

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        child: SizedBox(
          height: 92,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: 72,
                decoration: BoxDecoration(
                  color: p.card,
                  borderRadius: AppRadius.xlAll,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: context.brightness == Brightness.dark ? 0.4 : 0.08),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    for (var i = 0; i < half; i++) item(i),
                    const SizedBox(width: 84),
                    for (var i = half; i < items.length; i++) item(i),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                child: Tooltip(
                  message: centerTooltip ?? '',
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: p.background, shape: BoxShape.circle),
                    child: Material(
                      color: AppColors.primary,
                      shape: const CircleBorder(),
                      elevation: 0,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onCenter,
                        child: Container(
                          width: 62,
                          height: 62,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: AppShadows.glow(AppColors.primary),
                            border: centerSelected ? Border.all(color: Colors.white, width: 2.5) : null,
                          ),
                          child: Icon(centerIcon, color: Colors.white, size: 30),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.item, required this.selected, required this.onTap});

  final BottomNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : context.palette.muted;
    Widget icon = Icon(selected ? item.selectedIcon : item.icon, color: color, size: 24);
    if (item.badge > 0) icon = Badge(label: Text('${item.badge}'), child: icon);
    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(height: 4),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelSmall!.copyWith(color: color, fontWeight: selected ? FontWeight.w700 : FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
