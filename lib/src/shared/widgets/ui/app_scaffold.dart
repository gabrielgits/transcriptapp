import 'package:flutter/material.dart';

import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';
import 'app_top_bar.dart';

/// Page frame: template background, [AppTopBar] and content limited to a
/// readable width on large screens.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    this.title,
    this.actions = const [],
    this.showBack = true,
    this.topBar,
    required this.body,
    this.bottomBar,
    this.floatingActionButton,
    this.maxWidth = 640,
  });

  final String? title;
  final List<Widget> actions;
  final bool showBack;

  /// Replaces the default [AppTopBar].
  final PreferredSizeWidget? topBar;
  final Widget body;
  final Widget? bottomBar;
  final Widget? floatingActionButton;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: topBar ?? (title == null && actions.isEmpty && !showBack ? null : AppTopBar(title: title, actions: actions, showBack: showBack)),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomBar,
      body: CenteredContent(maxWidth: maxWidth, child: body),
    );
  }
}

/// Centres [child] horizontally within [maxWidth].
class CenteredContent extends StatelessWidget {
  const CenteredContent({super.key, required this.child, this.maxWidth = AppSpacing.contentMaxWidth});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(constraints: BoxConstraints(maxWidth: maxWidth), child: child),
    );
  }
}

/// Bottom bar holding a single wide primary action (forms, test play).
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.sm, AppSpacing.page, AppSpacing.lg),
        child: Center(heightFactor: 1, child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 600), child: child)),
      ),
    );
  }
}
