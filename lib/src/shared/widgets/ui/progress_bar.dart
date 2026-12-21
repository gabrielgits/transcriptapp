import 'package:flutter/material.dart';

import '../../design/app_colors.dart';

/// Thick rounded progress bar (0..1).
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({super.key, required this.value, this.color = AppColors.primary, this.track, this.height = 10});

  final double value;
  final Color color;
  final Color? track;
  final double height;

  @override
  Widget build(BuildContext context) {
    final v = value.isNaN ? 0.0 : value.clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: track ?? Colors.white.withValues(alpha: 0.85)),
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: v,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(height)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
