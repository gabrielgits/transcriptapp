import 'package:flutter/material.dart';
import 'package:transcriptapp/src/shared/design/app_colors.dart';

/// Five stars filled up to [rating] (0..5), with partial fill.
class RatingBar extends StatelessWidget {
  const RatingBar({super.key, required this.rating, this.size = 18, this.color = AppColors.warning});

  final double rating;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final empty = color.withValues(alpha: 0.3);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++)
          SizedBox.square(
            dimension: size,
            child: Stack(
              children: [
                Icon(Icons.star_rounded, color: empty, size: size),
                ClipRect(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: (rating - i).clamp(0.0, 1.0),
                    child: Icon(Icons.star_rounded, color: color, size: size),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
