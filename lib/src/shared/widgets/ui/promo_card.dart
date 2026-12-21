import 'package:flutter/material.dart';

import '../../design/app_colors.dart';
import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';

/// Dark navy card with a bold title and a white call-to-action ("New to Perps?").
class PromoCard extends StatelessWidget {
  const PromoCard({super.key, required this.title, this.subtitle, this.actionLabel, this.onAction, this.icon});

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.palette.ink,
        borderRadius: AppRadius.xlAll,
        boxShadow: AppShadows.soft(context.brightness),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (icon != null)
            Positioned(
              right: -18,
              bottom: -18,
              child: Icon(icon, size: 120, color: Colors.white.withValues(alpha: 0.06)),
            ),
          if (icon != null)
            Positioned(
              right: 18,
              top: 18,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: Icon(icon, size: 20, color: AppColors.primaryLight),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(right: icon == null ? 0 : 48),
                  child: Text(title, style: context.text.titleLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 6),
                  Text(subtitle!, style: context.text.bodySmall!.copyWith(color: Colors.white.withValues(alpha: 0.7))),
                ],
                if (actionLabel != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Material(
                    color: Colors.white,
                    borderRadius: AppRadius.smAll,
                    child: InkWell(
                      borderRadius: AppRadius.smAll,
                      onTap: onAction,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                        child: Text(
                          actionLabel!,
                          style: context.text.labelLarge!.copyWith(color: AppColors.ink, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
