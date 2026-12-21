import 'package:flutter/material.dart';

import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';

/// Segmented control of the template (active: navy, inactive: muted).
class SegmentedTabs extends StatelessWidget {
  const SegmentedTabs({super.key, required this.labels, required this.selected, required this.onChanged});

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: p.card, borderRadius: AppRadius.mdAll, boxShadow: AppShadows.soft(context.brightness)),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            if (i > 0) const SizedBox(width: 5),
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                decoration: BoxDecoration(
                  color: i == selected ? p.ink : p.cardMuted,
                  borderRadius: AppRadius.smAll,
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    borderRadius: AppRadius.smAll,
                    onTap: () => onChanged(i),
                    child: SizedBox(
                      height: 42,
                      child: Center(
                        child: Text(
                          labels[i],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.labelLarge!.copyWith(
                            color: i == selected ? Colors.white : p.muted,
                            fontWeight: i == selected ? FontWeight.w700 : FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// [SegmentedTabs] bound to the enclosing [DefaultTabController].
class SegmentedTabBar extends StatelessWidget {
  const SegmentedTabBar({super.key, required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final controller = DefaultTabController.of(context);
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) => SegmentedTabs(
        labels: labels,
        selected: controller.index,
        onChanged: controller.animateTo,
      ),
    );
  }
}
