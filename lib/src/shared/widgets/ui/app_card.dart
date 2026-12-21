import 'package:flutter/material.dart';

import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';

/// White rounded card with a soft shadow, the base surface of the UI.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.color,
    this.radius = AppRadius.lgAll,
    this.border,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final BorderRadius radius;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: AppShadows.soft(context.brightness),
      ),
      child: Material(
        color: color ?? context.palette.card,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: border == null ? null : BoxDecoration(borderRadius: radius, border: border),
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}
