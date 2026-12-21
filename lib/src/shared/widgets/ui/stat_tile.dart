import 'package:flutter/material.dart';

import '../../design/app_colors.dart';
import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';
import 'app_card.dart';
import 'tone_icon.dart';

/// Card with a pastel icon, a small label and a big value ("Rizon Wallet $582").
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.tone = AppTone.blue,
    this.suffix,
    this.footer,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final AppTone tone;
  final String? suffix;
  final Widget? footer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ToneIcon(icon: icon, tone: tone, size: 42),
          const SizedBox(height: AppSpacing.lg),
          Text(label, style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: value, style: context.text.headlineSmall!.copyWith(fontWeight: FontWeight.w800)),
                if (suffix != null)
                  TextSpan(text: ' $suffix', style: context.text.labelMedium!.copyWith(color: context.palette.muted)),
              ],
            ),
          ),
          if (footer != null) ...[const SizedBox(height: AppSpacing.sm), footer!],
        ],
      ),
    );
  }
}

/// Row of equally wide [StatTile]s (wraps to 2 per row on narrow screens).
class StatRow extends StatelessWidget {
  const StatRow({super.key, required this.children, this.gap = AppSpacing.md});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final perRow = c.maxWidth < 520 ? 2 : children.length.clamp(1, 4);
      final width = (c.maxWidth - gap * (perRow - 1)) / perRow;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [for (final child in children) SizedBox(width: width, child: child)],
      );
    });
  }
}
