import 'package:flutter/material.dart';

import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';
import 'app_card.dart';

/// Transaction-style row in its own card: leading circle, title/subtitle and a
/// coloured value on the right.
class ListRowCard extends StatelessWidget {
  const ListRowCard({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.value,
    this.valueColor,
    this.caption,
    this.trailing,
    this.onTap,
    this.highlighted = false,
  });

  final Widget? leading;
  final String title;
  final String? subtitle;
  final String? value;
  final Color? valueColor;

  /// Small text under [value].
  final String? caption;

  /// Extra widget after the value (pill, menu, chevron...).
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Draws a primary-coloured dot before the title (e.g. unread).
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 14),
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: AppSpacing.md)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (highlighted) ...[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(color: context.colors.primary, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Flexible(
                      child: Text(title, style: context.text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                if (subtitle != null && subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(subtitle!, style: context.text.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ],
            ),
          ),
          if (value != null || caption != null) ...[
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (value != null)
                  Text(value!, style: context.text.titleMedium!.copyWith(color: valueColor, fontWeight: FontWeight.w800)),
                if (caption != null) Text(caption!, style: context.text.bodySmall),
              ],
            ),
          ],
          if (trailing != null) ...[const SizedBox(width: AppSpacing.sm), trailing!],
        ],
      ),
    );
  }
}

/// Vertical list of [ListRowCard]s with consistent gaps (non-scrolling).
class CardColumn extends StatelessWidget {
  const CardColumn({super.key, required this.children, this.gap = AppSpacing.md});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[if (i > 0) SizedBox(height: gap), children[i]],
      ],
    );
  }
}

/// Responsive grid of cards: one column on phones, more on wide screens.
class ResponsiveCardGrid extends StatelessWidget {
  const ResponsiveCardGrid({super.key, required this.children, this.minItemWidth = 360, this.gap = AppSpacing.md});

  final List<Widget> children;
  final double minItemWidth;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final columns = (c.maxWidth / minItemWidth).floor().clamp(1, 4);
      if (columns == 1) return CardColumn(gap: gap, children: children);
      final width = (c.maxWidth - gap * (columns - 1)) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [for (final child in children) SizedBox(width: width, child: child)],
      );
    });
  }
}
