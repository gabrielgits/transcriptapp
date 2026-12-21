import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/features/home/ui/widgets/rating_bar_widget.dart';
import 'package:transcriptapp/src/features/home/ui/widgets/student_page.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/helpers.dart';
import 'package:transcriptapp/src/utils/settle.dart';

import '../../domain/models/dailypoint_model.dart';
import '../view_models/dailypoints_view_models.dart';

/// Daily points tab: average hero and the per-lesson evaluations.
class DailypointsListScreen extends ConsumerWidget {
  const DailypointsListScreen({super.key});

  /// Daily points go from 0 to 20.
  static (String, AppTone) describe(num point) => switch (point) {
        >= 18 => ('dailypoints.veryGood', AppTone.green),
        >= 14 => ('dailypoints.good', AppTone.blue),
        >= 10 => ('dailypoints.normal', AppTone.yellow),
        >= 6 => ('dailypoints.bad', AppTone.orange),
        _ => ('dailypoints.veryBad', AppTone.red),
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final report = ref.watch(getReportDailypointsViewModelProvider).valueOrNull;

    return StudentPage(
      title: tr('dailypoints.title'),
      onRefresh: () async {
        ref.invalidate(getReportDailypointsViewModelProvider);
        ref.invalidate(getAllDailypointsViewModelProvider);
        await settle(ref.read(getAllDailypointsViewModelProvider.future));
      },
      children: [
        HeroCard(
          label: tr('dailypoints.average'),
          value: BigNumber(report?.average ?? 0, suffix: tr('home.outOf20')),
          footer: Row(
            children: [
              RatingBar(rating: (report?.average ?? 0) / 4, size: 22, color: Colors.white),
              const Spacer(),
              Text(
                tr('home.records', namedArgs: {'count': '${report?.countAll ?? 0}'}),
                style: context.text.bodySmall!.copyWith(color: Colors.white.withValues(alpha: 0.85)),
              ),
            ],
          ),
        ),
        SectionHeader(title: tr('dailypoints.history'), info: tr('dailypoints.info')),
        AsyncStateView<List<DailypointModel>>(
          value: ref.watch(getAllDailypointsViewModelProvider),
          errorMessage: errorMessage,
          onRetry: () => ref.invalidate(getAllDailypointsViewModelProvider),
          data: (points) => points.isEmpty
              ? EmptyState(message: tr('dailypoints.empty'), icon: Icons.star_outline_rounded, tone: AppTone.orange)
              : CardColumn(children: [for (final p in points) _PointRow(point: p)]),
        ),
      ],
    );
  }
}

class _PointRow extends StatelessWidget {
  const _PointRow({required this.point});

  final DailypointModel point;

  @override
  Widget build(BuildContext context) {
    final (key, tone) = DailypointsListScreen.describe(point.point);
    final summary = point.classe.summary;
    return ListRowCard(
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(color: tone.background(context.brightness), shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Text('${point.point}', style: context.text.titleMedium!.copyWith(color: tone.color, fontWeight: FontWeight.w800)),
      ),
      title: summary.isEmpty ? tr('dailypoints.classeNumber') : summary,
      subtitle: dateHelper(date: point.createdAt.toString(), format: 'd MMM yyyy'),
      value: tr(key),
      valueColor: tone.color,
      caption: '${point.point} / 20',
    );
  }
}
