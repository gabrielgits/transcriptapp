import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';

/// Design-system values that [ColorScheme] does not cover.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.card,
    required this.cardMuted,
    required this.text,
    required this.muted,
    required this.outline,
    required this.ink,
    required this.success,
    required this.danger,
    required this.warning,
    required this.heroGradient,
  });

  final Color background;
  final Color card;
  final Color cardMuted;
  final Color text;
  final Color muted;
  final Color outline;

  /// Navy used by promo / dark hero cards and the active segment.
  final Color ink;
  final Color success;
  final Color danger;
  final Color warning;
  final Gradient heroGradient;

  static const light = AppPalette(
    background: AppColors.background,
    card: AppColors.surface,
    cardMuted: AppColors.surfaceMuted,
    text: AppColors.text,
    muted: AppColors.muted,
    outline: AppColors.outline,
    ink: AppColors.ink,
    success: AppColors.success,
    danger: AppColors.danger,
    warning: AppColors.warning,
    heroGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.primaryLight, AppColors.primary, AppColors.primaryDark],
    ),
  );

  static const dark = AppPalette(
    background: AppColors.backgroundDark,
    card: AppColors.surfaceDark,
    cardMuted: AppColors.surfaceMutedDark,
    text: AppColors.textDark,
    muted: AppColors.mutedDark,
    outline: AppColors.outlineDark,
    ink: Color(0xFF242938),
    success: Color(0xFF3CCB6F),
    danger: Color(0xFFFF5A5A),
    warning: AppColors.warning,
    heroGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.primary, AppColors.primaryDark, Color(0xFF0B6E95)],
    ),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? card,
    Color? cardMuted,
    Color? text,
    Color? muted,
    Color? outline,
    Color? ink,
    Color? success,
    Color? danger,
    Color? warning,
    Gradient? heroGradient,
  }) =>
      AppPalette(
        background: background ?? this.background,
        card: card ?? this.card,
        cardMuted: cardMuted ?? this.cardMuted,
        text: text ?? this.text,
        muted: muted ?? this.muted,
        outline: outline ?? this.outline,
        ink: ink ?? this.ink,
        success: success ?? this.success,
        danger: danger ?? this.danger,
        warning: warning ?? this.warning,
        heroGradient: heroGradient ?? this.heroGradient,
      );

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardMuted: Color.lerp(cardMuted, other.cardMuted, t)!,
      text: Color.lerp(text, other.text, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      success: Color.lerp(success, other.success, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      heroGradient: Gradient.lerp(heroGradient, other.heroGradient, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
  TextTheme get text => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
  Brightness get brightness => Theme.of(this).brightness;
}

abstract final class AppTheme {
  static const fontFamily = 'PlusJakartaSans';

  static ThemeData light() => _build(Brightness.light, AppPalette.light);
  static ThemeData dark() => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette p) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.primary.withValues(alpha: isDark ? 0.22 : 0.12),
      onPrimaryContainer: isDark ? AppColors.primaryLight : AppColors.primaryDark,
      secondary: p.ink,
      onSecondary: Colors.white,
      secondaryContainer: p.cardMuted,
      onSecondaryContainer: p.text,
      tertiary: AppColors.purple,
      onTertiary: Colors.white,
      error: p.danger,
      onError: Colors.white,
      errorContainer: p.danger.withValues(alpha: 0.12),
      onErrorContainer: p.danger,
      surface: p.card,
      onSurface: p.text,
      onSurfaceVariant: p.muted,
      surfaceContainerLowest: p.card,
      surfaceContainerLow: p.card,
      surfaceContainer: p.card,
      surfaceContainerHigh: p.cardMuted,
      surfaceContainerHighest: p.cardMuted,
      outline: p.outline,
      outlineVariant: p.outline,
      inverseSurface: isDark ? AppColors.surface : AppColors.ink,
      onInverseSurface: isDark ? AppColors.text : Colors.white,
      inversePrimary: AppColors.primaryLight,
      shadow: Colors.black,
      scrim: Colors.black,
      surfaceTint: Colors.transparent,
    );

    final base = ThemeData(useMaterial3: true, brightness: brightness, fontFamily: fontFamily);
    final text = _textTheme(base.textTheme, p);

    const inputRadius = BorderRadius.all(Radius.circular(14));
    OutlineInputBorder border(Color c, [double w = 1.4]) =>
        OutlineInputBorder(borderRadius: inputRadius, borderSide: BorderSide(color: c, width: w));

    final buttonShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));
    const buttonPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 16);
    final buttonText = text.labelLarge!.copyWith(fontWeight: FontWeight.w700);

    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: p.background,
      canvasColor: p.background,
      textTheme: text,
      extensions: [p],
      dividerTheme: DividerThemeData(color: p.outline, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: p.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: text.titleMedium,
      ),
      cardTheme: CardThemeData(
        color: p.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: p.muted,
        titleTextStyle: text.titleSmall,
        subtitleTextStyle: text.bodySmall,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: p.cardMuted,
          shape: buttonShape,
          padding: buttonPadding,
          textStyle: buttonText,
          elevation: 0,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.card,
          foregroundColor: p.text,
          shape: buttonShape,
          padding: buttonPadding,
          textStyle: buttonText,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.text,
          side: BorderSide(color: p.outline, width: 1.4),
          shape: buttonShape,
          padding: buttonPadding,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: buttonText,
          shape: buttonShape,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(foregroundColor: p.text)),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: StadiumBorder(),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.cardMuted,
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: text.bodyMedium!.copyWith(color: p.muted),
        labelStyle: text.bodyMedium!.copyWith(color: p.muted),
        floatingLabelStyle: text.bodyMedium!.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
        prefixIconColor: p.muted,
        suffixIconColor: p.muted,
        border: border(Colors.transparent),
        enabledBorder: border(Colors.transparent),
        focusedBorder: border(AppColors.primary),
        errorBorder: border(p.danger),
        focusedErrorBorder: border(p.danger),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: p.cardMuted,
        selectedColor: AppColors.primary.withValues(alpha: 0.16),
        labelStyle: text.labelMedium,
        side: BorderSide.none,
        shape: const StadiumBorder(),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.xlAll),
        titleTextStyle: text.titleLarge,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: p.outline,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl))),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? AppColors.surfaceMutedDark : AppColors.ink,
        contentTextStyle: text.bodyMedium!.copyWith(color: Colors.white),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: p.card,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: p.text,
        unselectedLabelColor: p.muted,
        indicatorColor: AppColors.primary,
        dividerColor: Colors.transparent,
        labelStyle: text.labelLarge!.copyWith(fontWeight: FontWeight.w700),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: p.cardMuted,
          foregroundColor: p.muted,
          selectedBackgroundColor: p.ink,
          selectedForegroundColor: Colors.white,
          side: BorderSide.none,
          shape: buttonShape,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all(Colors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.primary : p.outline,
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.primary : Colors.transparent,
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.primary : p.muted,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: p.cardMuted,
        circularTrackColor: Colors.transparent,
      ),
      badgeTheme: BadgeThemeData(backgroundColor: p.danger, textColor: Colors.white),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: p.ink, borderRadius: AppRadius.smAll),
        textStyle: text.bodySmall!.copyWith(color: Colors.white),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: p.cardMuted,
          border: border(Colors.transparent),
          enabledBorder: border(Colors.transparent),
        ),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.xlAll),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: p.card,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.xlAll),
      ),
    );
  }

  static TextTheme _textTheme(TextTheme base, AppPalette p) {
    TextStyle s(TextStyle? b, double size, FontWeight w, {double? height, double spacing = 0, Color? color}) =>
        (b ?? const TextStyle()).copyWith(
          fontFamily: fontFamily,
          fontSize: size,
          fontWeight: w,
          height: height,
          letterSpacing: spacing,
          color: color ?? p.text,
        );

    return base.copyWith(
      displayLarge: s(base.displayLarge, 48, FontWeight.w800, height: 1.05, spacing: -1.2),
      displayMedium: s(base.displayMedium, 40, FontWeight.w800, height: 1.05, spacing: -1),
      displaySmall: s(base.displaySmall, 34, FontWeight.w800, height: 1.1, spacing: -0.8),
      headlineLarge: s(base.headlineLarge, 30, FontWeight.w800, height: 1.15, spacing: -0.6),
      headlineMedium: s(base.headlineMedium, 26, FontWeight.w800, height: 1.15, spacing: -0.5),
      headlineSmall: s(base.headlineSmall, 22, FontWeight.w700, height: 1.2, spacing: -0.3),
      titleLarge: s(base.titleLarge, 19, FontWeight.w700, height: 1.25, spacing: -0.2),
      titleMedium: s(base.titleMedium, 16, FontWeight.w700, height: 1.3),
      titleSmall: s(base.titleSmall, 14.5, FontWeight.w600, height: 1.3),
      bodyLarge: s(base.bodyLarge, 15.5, FontWeight.w500, height: 1.45),
      bodyMedium: s(base.bodyMedium, 14, FontWeight.w500, height: 1.45),
      bodySmall: s(base.bodySmall, 12.5, FontWeight.w500, height: 1.4, color: p.muted),
      labelLarge: s(base.labelLarge, 14, FontWeight.w600),
      labelMedium: s(base.labelMedium, 12.5, FontWeight.w600),
      labelSmall: s(base.labelSmall, 11, FontWeight.w600, spacing: 0.2, color: p.muted),
    );
  }
}
