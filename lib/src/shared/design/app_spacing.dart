import 'package:flutter/material.dart';

/// Spacing, radius and elevation tokens.
abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 28.0;

  /// Horizontal padding of page content.
  static const page = 20.0;

  /// Max width of page content on wide screens.
  static const contentMaxWidth = 1180.0;

  /// Room left below scrollable content for the floating bottom navigation.
  static const bottomNavClearance = 120.0;
}

abstract final class AppRadius {
  static const sm = 12.0;
  static const md = 16.0;
  static const lg = 20.0;
  static const xl = 28.0;

  static const smAll = BorderRadius.all(Radius.circular(sm));
  static const mdAll = BorderRadius.all(Radius.circular(md));
  static const lgAll = BorderRadius.all(Radius.circular(lg));
  static const xlAll = BorderRadius.all(Radius.circular(xl));
}

abstract final class AppShadows {
  static List<BoxShadow> soft(Brightness brightness) => brightness == Brightness.dark
      ? const []
      : const [
          BoxShadow(color: Color(0x0F1C1F2A), blurRadius: 24, offset: Offset(0, 8)),
          BoxShadow(color: Color(0x081C1F2A), blurRadius: 4, offset: Offset(0, 1)),
        ];

  static List<BoxShadow> glow(Color color) => [
        BoxShadow(color: color.withValues(alpha: 0.35), blurRadius: 24, offset: const Offset(0, 10)),
      ];
}
