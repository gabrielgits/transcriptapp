import 'package:flutter/material.dart';

import '../../design/app_colors.dart';
import '../../design/app_theme.dart';

/// Circular avatar: network [photo] when available, otherwise [name] initials.
class AppAvatar extends StatelessWidget {
  const AppAvatar({super.key, this.photo = '', this.name = '', this.radius = 22, this.ring = false});

  final String photo;
  final String name;
  final double radius;

  /// White ring around the avatar (used on coloured backgrounds).
  final bool ring;

  static String initialsOf(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '';
    return (parts.first[0] + (parts.length > 1 ? parts.last[0] : '')).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final initials = initialsOf(name);
    final avatar = CircleAvatar(
      radius: radius,
      backgroundColor: AppTone.blue.background(context.brightness),
      foregroundColor: AppColors.primaryDark,
      backgroundImage: photo.isEmpty ? null : NetworkImage(photo),
      child: photo.isNotEmpty
          ? null
          : initials.isEmpty
              ? Icon(Icons.person_rounded, size: radius)
              : Text(initials, style: TextStyle(fontSize: radius * 0.72, fontWeight: FontWeight.w700)),
    );
    if (!ring) return avatar;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: avatar,
    );
  }
}
