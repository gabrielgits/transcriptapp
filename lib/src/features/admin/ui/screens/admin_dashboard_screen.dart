import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/score.dart';
import 'package:transcriptapp/src/utils/settle.dart';

import '../../domain/models/admin_views_models.dart';
import '../view_models/admin_courses_view_model.dart';
import '../view_models/admin_dashboard_view_model.dart';
import '../view_models/admin_session_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';
import '../widgets/status_chips.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(staffCoursesProvider);
    ref.invalidate(adminDashboardProvider);
    await settle(ref.read(adminDashboardProvider.future));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(adminDashboardProvider);
    return AdminAsyncView<List<CourseDashboardModel>>(
      value: dashboard,
      onRetry: () => ref.invalidate(adminDashboardProvider),
      data: (cards) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSpacing.contentMaxWidth + adminGutter(context) * 2),
          child: RefreshIndicator(
            onRefresh: () => _refresh(ref),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: adminListPadding(context, top: AppSpacing.lg),
              children: [
                _OverviewHero(cards: cards),
                if (cards.isEmpty)
                  AdminEmptyState(message: tr('admin.courses.noCourses'), icon: Icons.class_outlined)
                else
                  for (final card in cards) _CourseBlock(card: card),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OverviewHero extends ConsumerWidget {
  const _OverviewHero({required this.cards});

  final List<CourseDashboardModel> cards;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staff = ref.watch(staffIdentityProvider);
    final students = cards.fold<int>(0, (n, c) => n + c.studentCount);
    final openExams = cards.fold<int>(0, (n, c) => n + c.openExamCount);
    final averages = [for (final c in cards) if (c.averageFinal != null) c.averageFinal!];
    final average = averages.isEmpty ? null : averages.reduce((a, b) => a + b) / averages.length;

    return HeroCard(
      label: tr('admin.welcome', namedArgs: {'name': staff?.name ?? ''}),
      trailing: Tooltip(
        message: tr('admin.dashboard.overallInfo'),
        triggerMode: TooltipTriggerMode.tap,
        child: const Icon(Icons.info_outline_rounded, size: 20),
      ),
      value: average == null
          ? Text('—', style: context.text.displaySmall!.copyWith(color: Colors.white))
          : BigNumber(average, suffix: tr('home.outOf20')),
      caption: Text(tr('admin.dashboard.overview', namedArgs: {
        'courses': '${cards.length}',
        'students': '$students',
        'exams': '$openExams',
      })),
      actions: [
        HeroButton(
          label: tr('admin.lessons.create'),
          icon: Icons.add_rounded,
          onPressed: () => context.go('/admin/lessons'),
        ),
        HeroButton(
          label: tr('admin.exams.create'),
          icon: Icons.north_east_rounded,
          primary: false,
          onPressed: () => context.go('/admin/exams'),
        ),
      ],
    );
  }
}

class _CourseBlock extends ConsumerWidget {
  const _CourseBlock({required this.card});

  final CourseDashboardModel card;

  void _open(BuildContext context, WidgetRef ref, String path) {
    ref.read(selectedCourseIdProvider.notifier).select(card.course.id);
    context.go(path);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = card.course;
    final average = card.averageFinal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: course.room.isEmpty ? course.name : '${course.name} · ${course.room}',
          info: course.teacherName.isEmpty ? null : course.teacherName,
          actionLabel: tr('admin.dashboard.openCourse'),
          onViewAll: () => _open(context, ref, '/admin/students'),
          padding: const EdgeInsets.only(top: AppSpacing.xxl, bottom: AppSpacing.md),
        ),
        StatRow(
          children: [
            StatTile(
              icon: Icons.people_rounded,
              tone: AppTone.green,
              label: tr('admin.dashboard.students'),
              value: '${card.studentCount}',
              onTap: () => _open(context, ref, '/admin/students'),
            ),
            StatTile(
              icon: Icons.quiz_rounded,
              tone: AppTone.pink,
              label: tr('admin.dashboard.openExams'),
              value: '${card.openExamCount}',
              onTap: () => _open(context, ref, '/admin/exams'),
            ),
            StatTile(
              icon: Icons.insights_rounded,
              tone: average == null ? AppTone.neutral : (average >= passMark ? AppTone.blue : AppTone.red),
              label: tr('admin.dashboard.averageFinal'),
              value: formatScore(average),
              suffix: average == null ? null : '/ 20',
            ),
          ],
        ),
        SectionHeader(title: tr('admin.dashboard.latestResults')),
        if (card.latestResults.isEmpty)
          AppCard(child: EmptyState(message: tr('admin.dashboard.noResults'), icon: Icons.assignment_outlined))
        else
          ResponsiveCardGrid(
            minItemWidth: 420,
            children: [
              for (final r in card.latestResults)
                ListRowCard(
                  leading: AppAvatar(name: r.studentName, radius: 23),
                  title: r.studentName.isEmpty ? r.teste.studentId : r.studentName,
                  subtitle: '${r.teste.exam.name} • ${formatAdminDateTime(context, r.teste.finishedAt)}',
                  value: formatScore(r.teste.score),
                  valueColor: scoreColor(context, r.teste.score),
                  trailing: StatusTag(status: r.teste.status),
                  onTap: () => _open(context, ref, '/admin/exams/${r.teste.examId}/tests/${r.teste.id}'),
                ),
            ],
          ),
      ],
    );
  }
}
