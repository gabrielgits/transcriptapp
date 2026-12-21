import 'package:flutter/material.dart';

/// Raw colour tokens of the Transcript design system.
abstract final class AppColors {
  // Brand
  static const primary = Color(0xFF1BA9DC);
  static const primaryDark = Color(0xFF0E8FC0);
  static const primaryLight = Color(0xFF4CC3EC);
  static const ink = Color(0xFF1C1F2A);
  static const inkSoft = Color(0xFF2A2E3B);

  // Light surfaces
  static const background = Color(0xFFF4F5F7);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFEDEEF1);
  static const text = Color(0xFF15171E);
  static const muted = Color(0xFF8A8F9C);
  static const outline = Color(0xFFE3E5EA);

  // Dark surfaces
  static const backgroundDark = Color(0xFF0F1117);
  static const surfaceDark = Color(0xFF1A1D26);
  static const surfaceMutedDark = Color(0xFF242833);
  static const textDark = Color(0xFFF2F3F5);
  static const mutedDark = Color(0xFF9096A3);
  static const outlineDark = Color(0xFF2E3240);

  // Semantic
  static const success = Color(0xFF1E9E4A);
  static const danger = Color(0xFFE03A3A);
  static const warning = Color(0xFFF2A93B);
  static const info = primary;

  // Pastel icon backgrounds (light) and their foregrounds.
  static const orange = Color(0xFFF07B2C);
  static const blue = Color(0xFF1BA9DC);
  static const green = Color(0xFF22B45E);
  static const purple = Color(0xFF8B5CF6);
  static const pink = Color(0xFFE8488A);
  static const yellow = Color(0xFFE6A700);
}

/// A tone used by pastel icon badges, stat tiles and settings rows.
enum AppTone {
  blue(AppColors.blue),
  orange(AppColors.orange),
  green(AppColors.green),
  purple(AppColors.purple),
  pink(AppColors.pink),
  yellow(AppColors.yellow),
  red(AppColors.danger),
  neutral(AppColors.muted);

  const AppTone(this.color);
  final Color color;

  /// Soft background matching [color] for the given brightness.
  Color background(Brightness brightness) =>
      color.withValues(alpha: brightness == Brightness.dark ? 0.18 : 0.12);
}
