import 'package:flutter/material.dart';

import '../../design/app_colors.dart';
import '../../design/app_theme.dart';

/// Small rounded label with an optional icon, tinted by [tone].
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.label, this.tone = AppTone.blue, this.icon, this.solid = false});

  final String label;
  final AppTone tone;
  final IconData? icon;

  /// Solid background (white text) instead of the pastel one.
  final bool solid;

  @override
  Widget build(BuildContext context) {
    final fg = solid ? Colors.white : tone.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: solid ? tone.color : tone.background(context.brightness),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 13, color: fg), const SizedBox(width: 4)],
          Text(label, style: context.text.labelSmall!.copyWith(color: fg, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
