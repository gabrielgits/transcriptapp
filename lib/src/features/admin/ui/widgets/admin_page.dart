import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import '../screens/admin_shell.dart';

/// Horizontal padding of admin content.
double adminGutter(BuildContext context) => isAdminCompact(context) ? AppSpacing.page : 28;

/// Bottom padding of scrollable admin content: leaves room for the floating
/// bottom navigation on section roots of the compact layout.
double adminBottomPadding(BuildContext context) {
  if (!isAdminCompact(context)) return AppSpacing.xxl;
  final location = GoRouterState.of(context).uri.path;
  return adminParentLocation(location) == null ? AppSpacing.bottomNavClearance : AppSpacing.xxl;
}

/// Padding for admin lists.
EdgeInsets adminListPadding(BuildContext context, {double top = AppSpacing.sm}) {
  final g = adminGutter(context);
  return EdgeInsets.fromLTRB(g, top, g, adminBottomPadding(context));
}

/// Content frame of an admin section: optional header and toolbar (search +
/// actions) above a body, constrained to a readable width on desktop.
class AdminPage extends StatelessWidget {
  const AdminPage(
      {super.key,
      required this.body,
      this.toolbar = const [],
      this.header,
      this.maxWidth = AppSpacing.contentMaxWidth});

  final Widget body;
  final List<Widget> toolbar;
  final Widget? header;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final g = adminGutter(context);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth + g * 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (header != null) Padding(padding: EdgeInsets.fromLTRB(g, AppSpacing.md, g, 0), child: header),
            if (toolbar.isNotEmpty)
              Padding(
                padding: EdgeInsets.fromLTRB(g, AppSpacing.lg, g, AppSpacing.sm),
                child: LayoutBuilder(
                  builder: (context, c) => Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.md,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      for (final w in toolbar)
                        // Inputs take the full width on phones.
                        if (c.maxWidth < 560 && (w is AdminSearchField || w is AdminToolbarField))
                          SizedBox(width: c.maxWidth, child: w)
                        else
                          w,
                    ],
                  ),
                ),
              ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

/// Marks a toolbar input that should stretch on phones.
class AdminToolbarField extends StatelessWidget {
  const AdminToolbarField({super.key, required this.child, this.width = 300});

  final Widget child;
  final double width;

  @override
  Widget build(BuildContext context) => SizedBox(width: width, child: child);
}

/// Search box used in list toolbars.
class AdminSearchField extends StatelessWidget {
  const AdminSearchField({super.key, required this.onChanged, this.hintKey = 'admin.common.search'});

  final ValueChanged<String> onChanged;
  final String hintKey;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: DecoratedBox(
        decoration: BoxDecoration(borderRadius: AppRadius.mdAll, boxShadow: AppShadows.soft(context.brightness)),
        child: TextField(
          onChanged: (v) => onChanged(v.trim().toLowerCase()),
          decoration: InputDecoration(
            isDense: true,
            fillColor: context.palette.card,
            prefixIcon: const Icon(Icons.search_rounded, size: 20),
            hintText: tr(hintKey),
            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          ),
        ),
      ),
    );
  }
}

/// Primary toolbar button ("New ...").
class AdminAddButton extends StatelessWidget {
  const AdminAddButton({super.key, required this.label, required this.onPressed, this.icon = Icons.add_rounded});

  final String label;
  final VoidCallback onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15)),
    );
  }
}

/// True when [query] (already lower-cased) is empty or contained in any of [fields].
bool matchesSearch(String query, Iterable<String> fields) =>
    query.isEmpty || fields.any((f) => f.toLowerCase().contains(query));

/// Scrollable list of cards: one column on phones, two from [twoColumnsFrom].
class AdminCardList extends StatelessWidget {
  const AdminCardList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.onRefresh,
    this.twoColumnsFrom = 980,
    this.header,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Future<void> Function()? onRefresh;
  final double twoColumnsFrom;

  /// Optional widget scrolled above the items (e.g. summary tiles).
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final columns = c.maxWidth >= twoColumnsFrom ? 2 : 1;
      final rows = (itemCount / columns).ceil();
      final extra = header == null ? 0 : 1;
      Widget list = ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: adminListPadding(context),
        itemCount: rows + extra,
        separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
        itemBuilder: (context, r) {
          if (header != null && r == 0) return header!;
          final row = r - extra;
          if (columns == 1) return itemBuilder(context, row);
          final first = row * 2;
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: itemBuilder(context, first)),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: first + 1 < itemCount ? itemBuilder(context, first + 1) : const SizedBox()),
              ],
            ),
          );
        },
      );
      if (onRefresh != null) list = RefreshIndicator(onRefresh: onRefresh!, child: list);
      return list;
    });
  }
}

/// "⋮" actions button with a rounded popup menu.
class AdminActionsMenu extends StatelessWidget {
  const AdminActionsMenu({super.key, required this.items, required this.onSelected});

  final List<(String value, IconData icon, String label, bool destructive)> items;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: tr('admin.common.actions'),
      icon: Icon(Icons.more_horiz_rounded, color: context.palette.muted),
      onSelected: onSelected,
      itemBuilder: (_) => [
        for (final (value, icon, label, destructive) in items)
          PopupMenuItem(
            value: value,
            child: Row(
              children: [
                Icon(icon, size: 20, color: destructive ? context.palette.danger : context.palette.muted),
                const SizedBox(width: AppSpacing.md),
                Text(label, style: destructive ? TextStyle(color: context.palette.danger) : null),
              ],
            ),
          ),
      ],
    );
  }
}
