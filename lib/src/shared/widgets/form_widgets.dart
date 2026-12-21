import 'package:flutter/material.dart';

import '../design/app_colors.dart';
import '../design/app_spacing.dart';
import '../design/app_theme.dart';

enum AppButtonVariant { primary, dark, secondary, outlined, danger, text }

/// Full-height rounded button of the design system.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.loading = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;

  /// Shows a spinner and disables the button.
  final bool loading;

  /// Takes the full available width.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final (bg, fg) = switch (variant) {
      AppButtonVariant.primary => (AppColors.primary, Colors.white),
      AppButtonVariant.dark => (p.ink, Colors.white),
      AppButtonVariant.secondary => (p.cardMuted, p.text),
      AppButtonVariant.outlined => (Colors.transparent, p.text),
      AppButtonVariant.danger => (p.danger.withValues(alpha: 0.12), p.danger),
      AppButtonVariant.text => (Colors.transparent, AppColors.primary),
    };
    final child = loading
        ? SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2.4, color: fg))
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 19), const SizedBox(width: 8)],
              Flexible(child: Text(label, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center)),
            ],
          );
    final button = FilledButton(
      onPressed: loading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        disabledBackgroundColor: loading ? bg : p.cardMuted,
        disabledForegroundColor: p.muted,
        minimumSize: const Size(64, 52),
        side: variant == AppButtonVariant.outlined ? BorderSide(color: p.outline, width: 1.4) : null,
      ),
      child: child,
    );
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// Horizontal divider with an optional centred [child].
class AppDivider extends StatelessWidget {
  const AppDivider({super.key, this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    const line = Expanded(child: Divider());
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          line,
          if (child != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: DefaultTextStyle.merge(style: context.text.bodySmall, child: child!),
            ),
          line,
        ],
      ),
    );
  }
}

/// Filled text field with a label and a prefix icon.
class AppTextInput extends StatefulWidget {
  const AppTextInput({
    super.key,
    required this.label,
    this.controller,
    this.icon,
    this.obscureText = false,
    this.textInputType,
    this.hintText,
    this.textInputAction,
    this.onSubmitted,
    this.autofillHints,
    this.enabled = true,
  });

  final String label;
  final TextEditingController? controller;
  final IconData? icon;

  /// Password field: adds a show/hide toggle.
  final bool obscureText;
  final TextInputType? textInputType;
  final String? hintText;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;
  final bool enabled;

  @override
  State<AppTextInput> createState() => _AppTextInputState();
}

class _AppTextInputState extends State<AppTextInput> {
  late bool _hidden = widget.obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _hidden,
      enabled: widget.enabled,
      keyboardType: widget.textInputType,
      textInputAction: widget.textInputAction,
      onFieldSubmitted: widget.onSubmitted,
      autofillHints: widget.autofillHints,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hintText,
        prefixIcon: widget.icon == null ? null : Icon(widget.icon, size: 20),
        suffixIcon: widget.obscureText
            ? IconButton(
                icon: Icon(_hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 20),
                onPressed: () => setState(() => _hidden = !_hidden),
              )
            : null,
      ),
    );
  }
}

/// Vertical stack of form fields with consistent spacing.
class FormFields extends StatelessWidget {
  const FormFields({super.key, required this.children, this.gap = AppSpacing.md});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < children.length; i++) ...[if (i > 0) SizedBox(height: gap), children[i]],
      ],
    );
  }
}
