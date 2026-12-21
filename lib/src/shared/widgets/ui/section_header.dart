import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';

/// "Recent Transactions ⓘ ........ View All ›"
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.info, this.onViewAll, this.actionLabel, this.trailing, this.padding});

  final String title;

  /// Tooltip shown by the ⓘ icon; the icon is hidden when null.
  final String? info;
  final VoidCallback? onViewAll;

  /// Defaults to "View all".
  final String? actionLabel;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.only(top: AppSpacing.xl, bottom: AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Flexible(child: Text(title, style: context.text.titleMedium, overflow: TextOverflow.ellipsis)),
                if (info != null) ...[
                  const SizedBox(width: 6),
                  Tooltip(
                    message: info!,
                    triggerMode: TooltipTriggerMode.tap,
                    child: Icon(Icons.info_outline_rounded, size: 17, color: context.palette.muted),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing!,
          if (onViewAll != null)
            InkWell(
              borderRadius: AppRadius.smAll,
              onTap: onViewAll,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(actionLabel ?? tr('ui.viewAll'), style: context.text.labelMedium!.copyWith(color: context.palette.muted)),
                    Icon(Icons.chevron_right_rounded, size: 18, color: context.palette.muted),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
