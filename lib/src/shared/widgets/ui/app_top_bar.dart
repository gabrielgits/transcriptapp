import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../design/app_theme.dart';
import 'circle_icon_button.dart';

/// Top bar of the template: round "back" button, centred title, round actions.
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({super.key, this.title, this.leading, this.actions = const [], this.showBack = true, this.onBack});

  final String? title;
  final Widget? leading;
  final List<Widget> actions;

  /// Shows a back button when the route can pop (or [onBack] is set).
  final bool showBack;
  final VoidCallback? onBack;

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    final canPop = onBack != null || (showBack && GoRouter.of(context).canPop());
    final lead = leading ??
        (canPop
            ? CircleIconButton(
                icon: Icons.keyboard_return_rounded,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: onBack ?? () => context.pop(),
              )
            : null);
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: preferredSize.height,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              SizedBox(width: 44 + (actions.length > 1 ? 52.0 * (actions.length - 1) : 0), child: Align(alignment: Alignment.centerLeft, child: lead)),
              Expanded(
                child: Text(
                  title ?? '',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleMedium,
                ),
              ),
              SizedBox(
                width: 44 + (actions.length > 1 ? 52.0 * (actions.length - 1) : 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    for (var i = 0; i < actions.length; i++) ...[if (i > 0) const SizedBox(width: 8), actions[i]],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
