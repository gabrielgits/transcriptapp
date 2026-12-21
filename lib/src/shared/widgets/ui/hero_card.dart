import 'package:flutter/material.dart';

import '../../design/app_colors.dart';
import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';

enum HeroStyle { brand, dark }

/// Large highlighted card from the template ("Total Balance" / "Cashback").
/// [brand] uses the cyan gradient, [dark] the navy one.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    this.header,
    this.label,
    this.value,
    this.caption,
    this.trailing,
    this.footer,
    this.actions = const [],
    this.style = HeroStyle.brand,
    this.padding = const EdgeInsets.all(AppSpacing.xl),
  });

  /// Content above the label (e.g. a white user strip).
  final Widget? header;
  final String? label;

  /// Main value (usually a [BigNumber]).
  final Widget? value;
  final Widget? caption;
  final Widget? trailing;

  /// Free content below the value (progress bar, text...).
  final Widget? footer;
  final List<Widget> actions;
  final HeroStyle style;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final brand = style == HeroStyle.brand;
    final gradient = brand
        ? context.palette.heroGradient
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [context.palette.ink, Color.lerp(context.palette.ink, Colors.black, 0.25)!],
          );
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: AppRadius.xlAll,
        boxShadow: brand ? AppShadows.glow(AppColors.primary) : AppShadows.soft(context.brightness),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _HeroPatternPainter(Colors.white.withValues(alpha: brand ? 0.09 : 0.05)))),
          Padding(
            padding: padding,
            child: DefaultTextStyle.merge(
              style: const TextStyle(color: Colors.white),
              child: IconTheme.merge(
                data: const IconThemeData(color: Colors.white),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (header != null) ...[header!, const SizedBox(height: AppSpacing.xl)],
                    if (label != null || trailing != null)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              label ?? '',
                              style: context.text.bodyMedium!.copyWith(color: Colors.white.withValues(alpha: 0.85)),
                            ),
                          ),
                          if (trailing != null) trailing!,
                        ],
                      ),
                    if (value != null) ...[const SizedBox(height: AppSpacing.xs), value!],
                    if (caption != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      DefaultTextStyle.merge(
                        style: context.text.bodySmall!.copyWith(color: Colors.white.withValues(alpha: 0.8)),
                        child: caption!,
                      ),
                    ],
                    if (footer != null) ...[const SizedBox(height: AppSpacing.lg), footer!],
                    if (actions.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xl),
                      Row(
                        children: [
                          for (var i = 0; i < actions.length; i++) ...[
                            if (i > 0) const SizedBox(width: AppSpacing.md),
                            Expanded(child: actions[i]),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Button placed on a [HeroCard]: white solid ([primary]) or translucent.
class HeroButton extends StatelessWidget {
  const HeroButton({super.key, required this.label, required this.icon, this.onPressed, this.primary = true});

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final fg = primary ? AppColors.ink : Colors.white;
    return Material(
      color: primary ? Colors.white : Colors.white.withValues(alpha: 0.18),
      borderRadius: AppRadius.mdAll,
      child: InkWell(
        borderRadius: AppRadius.mdAll,
        onTap: onPressed,
        child: Container(
          height: 50,
          decoration: primary
              ? null
              : BoxDecoration(
                  borderRadius: AppRadius.mdAll,
                  border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
                ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: fg),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelLarge!.copyWith(color: fg, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Big number with the decimal part faded, like "$2,545.00".
class BigNumber extends StatelessWidget {
  const BigNumber(this.value, {super.key, this.suffix, this.decimals = 1, this.color = Colors.white, this.size = 40});

  final double value;
  final String? suffix;
  final int decimals;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final str = (value.isNaN ? 0.0 : value).toStringAsFixed(decimals);
    final dot = str.indexOf('.');
    final whole = dot < 0 ? str : str.substring(0, dot);
    final frac = dot < 0 ? '' : str.substring(dot);
    final base = context.text.displaySmall!.copyWith(color: color, fontSize: size);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: whole, style: base),
          if (frac.isNotEmpty) TextSpan(text: frac, style: base.copyWith(color: color.withValues(alpha: 0.6))),
          if (suffix != null)
            TextSpan(
              text: ' $suffix',
              style: base.copyWith(fontSize: size * 0.4, color: color.withValues(alpha: 0.75), letterSpacing: 0),
            ),
        ],
      ),
    );
  }
}

/// Subtle geometric chevrons on the right side of hero cards.
class _HeroPatternPainter extends CustomPainter {
  _HeroPatternPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 26
      ..strokeJoin = StrokeJoin.miter;
    final h = size.height;
    for (var i = 0; i < 2; i++) {
      final x = size.width - 40 - i * 70.0;
      final path = Path()
        ..moveTo(x - 50, h * 0.1)
        ..lineTo(x + 10, h * 0.45)
        ..lineTo(x - 50, h * 0.8);
      canvas.drawPath(path, paint);
    }
    canvas.drawCircle(Offset(size.width + 10, h + 10), 70, paint..strokeWidth = 18);
  }

  @override
  bool shouldRepaint(covariant _HeroPatternPainter oldDelegate) => oldDelegate.color != color;
}
