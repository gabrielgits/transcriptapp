import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/core/constants.dart';
import 'package:transcriptapp/src/features/attendances/ui/view_models/attendances_view_model.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/student_score_view_model.dart';
import 'package:transcriptapp/src/features/config/ui/widgets/locales_widget.dart';
import 'package:transcriptapp/src/features/dailypoints/ui/view_models/dailypoints_view_models.dart';
import 'package:transcriptapp/src/features/notifications/ui/view_models/notifications_view_model.dart';
import 'package:transcriptapp/src/features/testes/ui/view_models/testes_view_models.dart';
import 'package:transcriptapp/src/features/testes/ui/widgets/teste_row.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/score.dart';
import 'package:transcriptapp/src/utils/settle.dart';

import '../widgets/student_page.dart';

/// Student dashboard: final-average hero, summary tiles, latest tests.
class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StudentPage(
      onRefresh: () async {
        ref.invalidate(studentScoreViewModelProvider);
        ref.invalidate(getReportAttendancesViewModelProvider);
        ref.invalidate(getReportDailypointsViewModelProvider);
        ref.invalidate(getReportTestesViewModelProvider);
        await settle(ref.read(studentScoreViewModelProvider.future));
      },
      children: [
        const _ScoreHero(),
        SectionHeader(title: tr('home.summary'), info: tr('home.summaryInfo')),
        const _SummaryTiles(),
        SectionHeader(
          title: tr('home.examsPoints'),
          onViewAll: () => context.goNamed('testes'),
        ),
        const _LatestTestes(),
        const SizedBox(height: AppSpacing.xl),
        PromoCard(
          title: AppConstants.schoolName,
          subtitle: tr('msn.welcome'),
          actionLabel: tr('home.about'),
          icon: Icons.school_rounded,
          onAction: () => context.pushNamed('about'),
        ),
      ],
    );
  }
}

class _ScoreHero extends ConsumerWidget {
  const _ScoreHero();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider).user;
    final score = ref.watch(studentScoreViewModelProvider);
    final unread = ref.watch(unreadNotificationsCountProvider).valueOrNull ?? 0;
    final s = score.valueOrNull;

    return HeroCard(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, AppSpacing.xl),
      header: Container(
        padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
        decoration: BoxDecoration(color: context.palette.card, borderRadius: AppRadius.lgAll),
        child: Row(
          children: [
            AppAvatar(photo: user?.photo ?? '', name: user?.name ?? '', radius: 22),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: InkWell(
                onTap: () => context.goNamed('profile'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user?.name ?? '', style: context.text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(
                      user?.course.name ?? '',
                      style: context.text.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            CircleIconButton(
              icon: Icons.translate_rounded,
              size: 40,
              background: context.palette.cardMuted,
              tooltip: tr('settings.languages'),
              onPressed: () => showLanguageSheet(context),
            ),
            const SizedBox(width: AppSpacing.sm),
            CircleIconButton(
              icon: Icons.notifications_none_rounded,
              size: 40,
              background: context.palette.cardMuted,
              badge: unread,
              tooltip: tr('notifications.title'),
              onPressed: () => context.pushNamed('notifications'),
            ),
          ],
        ),
      ),
      label: tr('student.finalAverage'),
      value: score.isLoading && s == null
          ? const SizedBox(height: 48, child: Align(alignment: Alignment.centerLeft, child: LoadingState(compact: true)))
          : BigNumber(s?.finalAverage ?? 0, suffix: tr('home.outOf20')),
      caption: score.hasError
          ? Text(errorMessage(score.error))
          : Text(
              '${tr('student.testesAverage')} ${(s?.testesAverage ?? 0).toStringAsFixed(1)}  •  '
              '${tr('student.dailypointsAverageFinal')} +${(s?.dailypointsAverageFinal ?? 0).toStringAsFixed(1)}',
            ),
      actions: [
        HeroButton(
          label: tr('home.takeTest'),
          icon: Icons.play_arrow_rounded,
          onPressed: () => context.goNamed('testes'),
        ),
        HeroButton(
          label: tr('home.myGrades'),
          icon: Icons.north_east_rounded,
          primary: false,
          onPressed: () => context.goNamed('dailypoints'),
        ),
      ],
    );
  }
}

class _SummaryTiles extends ConsumerWidget {
  const _SummaryTiles();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final attendance = ref.watch(getReportAttendancesViewModelProvider).valueOrNull;
    final points = ref.watch(getReportDailypointsViewModelProvider).valueOrNull;
    final percent = attendance?.percent ?? 0;
    return StatRow(
      children: [
        StatTile(
          icon: Icons.event_available_rounded,
          tone: percentTone(percent),
          label: tr('home.attendances'),
          value: attendance == null ? '—' : percent.toStringAsFixed(0),
          suffix: attendance == null ? null : '%',
          footer: AppProgressBar(value: percent / 100, color: percentTone(percent).color, track: context.palette.cardMuted, height: 6),
          onTap: () => context.goNamed('attendances'),
        ),
        StatTile(
          icon: Icons.star_rounded,
          tone: AppTone.orange,
          label: tr('home.dailyPoint'),
          value: points == null ? '—' : points.average.toStringAsFixed(1),
          suffix: points == null ? null : '/ 20',
          footer: Text(tr('home.records', namedArgs: {'count': '${points?.countAll ?? 0}'}), style: context.text.bodySmall),
          onTap: () => context.goNamed('dailypoints'),
        ),
      ],
    );
  }
}

class _LatestTestes extends ConsumerWidget {
  const _LatestTestes();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncStateView(
      value: ref.watch(getReportTestesViewModelProvider),
      compact: true,
      errorMessage: errorMessage,
      onRetry: () => ref.invalidate(getReportTestesViewModelProvider),
      data: (report) => report.testes.isEmpty
          ? AppCard(
              child: EmptyState(message: tr('home.noTestes'), icon: Icons.assignment_outlined),
            )
          : CardColumn(children: [for (final t in report.testes) TesteRow(teste: t)]),
    );
  }
}
