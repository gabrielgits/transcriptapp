import 'package:flutter/material.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

/// Scrollable page of the student area. Leaves room for the floating
/// bottom navigation and supports pull-to-refresh.
class StudentPage extends StatelessWidget {
  const StudentPage({
    super.key,
    this.title,
    this.actions = const [],
    this.showBack = false,
    required this.children,
    this.onRefresh,
    this.bottomPadding = AppSpacing.bottomNavClearance,
  });

  final String? title;
  final List<Widget> actions;
  final bool showBack;
  final List<Widget> children;
  final Future<void> Function()? onRefresh;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    Widget list = ListView(
      physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      padding: EdgeInsets.fromLTRB(AppSpacing.page, title == null ? AppSpacing.sm : 0, AppSpacing.page, bottomPadding),
      children: children,
    );
    if (onRefresh != null) {
      list = RefreshIndicator(onRefresh: onRefresh!, child: list);
    }
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: title == null ? null : AppTopBar(title: title, actions: actions, showBack: showBack),
      body: SafeArea(
        top: title == null,
        bottom: false,
        child: CenteredContent(maxWidth: 680, child: list),
      ),
    );
  }
}
