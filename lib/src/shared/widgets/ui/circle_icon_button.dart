import 'package:flutter/material.dart';

import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';

/// Round icon button used in top bars ("back", "+", ...).
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
    this.size = 44,
    this.background,
    this.foreground,
    this.badge,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final double size;
  final Color? background;
  final Color? foreground;

  /// Optional badge count; hidden when null or zero.
  final int? badge;

  @override
  Widget build(BuildContext context) {
    final bg = background ?? context.palette.card;
    Widget iconWidget = Icon(icon, size: size * 0.45, color: foreground ?? context.palette.text);
    if ((badge ?? 0) > 0) {
      iconWidget = Badge(label: Text('${badge!}'), child: iconWidget);
    }
    final button = DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: background == null ? AppShadows.soft(context.brightness) : null,
      ),
      child: Material(
        color: bg,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(width: size, height: size, child: Center(child: iconWidget)),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}
