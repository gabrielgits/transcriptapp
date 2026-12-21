import 'package:flutter/material.dart';

import '../../design/app_colors.dart';
import '../../design/app_theme.dart';

/// Icon inside a pastel circle (e.g. settings rows, stat tiles).
class ToneIcon extends StatelessWidget {
  const ToneIcon({super.key, required this.icon, this.tone = AppTone.blue, this.size = 40});

  final IconData icon;
  final AppTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: tone.background(context.brightness), shape: BoxShape.circle),
      child: Icon(icon, color: tone.color, size: size * 0.5),
    );
  }
}
