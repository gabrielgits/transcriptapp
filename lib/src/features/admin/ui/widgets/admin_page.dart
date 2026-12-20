import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Content frame of an admin section: optional toolbar (search + actions)
/// above a body, constrained to a readable width on desktop.
class AdminPage extends StatelessWidget {
  const AdminPage({super.key, required this.body, this.toolbar = const [], this.header, this.maxWidth = 1200});

  final Widget body;
  final List<Widget> toolbar;
  final Widget? header;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (header != null) Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 0), child: header),
            if (toolbar.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: toolbar,
                ),
              ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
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
      child: TextField(
        onChanged: (v) => onChanged(v.trim().toLowerCase()),
        decoration: InputDecoration(
          isDense: true,
          prefixIcon: const Icon(Icons.search),
          hintText: tr(hintKey),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}

/// True when [query] (already lower-cased) is empty or contained in any of [fields].
bool matchesSearch(String query, Iterable<String> fields) =>
    query.isEmpty || fields.any((f) => f.toLowerCase().contains(query));
