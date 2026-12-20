import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/admin_views_models.dart';
import '../../domain/models/student_stats_model.dart';
import '../view_models/admin_accounts_view_model.dart';
import '../view_models/admin_session_view_model.dart';
import '../widgets/account_actions.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';
import '../widgets/status_chips.dart';

/// Stats, tests, attendances and daily points of one student.
class AdminStudentDetailScreen extends ConsumerWidget {
  const AdminStudentDetailScreen({super.key, required this.studentId});

  final String studentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdmin = ref.watch(staffIdentityProvider)?.isAdmin ?? false;
    return AdminAsyncView<StudentDetailModel>(
      value: ref.watch(studentDetailProvider(studentId)),
      onRetry: () => ref.invalidate(studentDetailProvider(studentId)),
      data: (detail) {
        final s = detail.student;
        return DefaultTabController(
          length: 3,
          child: AdminPage(
            header: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CircleAvatar(radius: 24, child: Text(s.name.isEmpty ? '?' : s.name[0].toUpperCase())),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.name, style: Theme.of(context).textTheme.titleLarge),
                          Text(s.phone),
                        ],
                      ),
                    ),
                    AccountStatusTag(active: s.isActive),
                    AccountActionsMenu(
                      user: s,
                      isAdmin: isAdmin,
                      onDeleted: () => context.go('/admin/students'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _StatsPanel(stats: detail.stats),
                const SizedBox(height: 8),
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  tabs: [
                    Tab(text: tr('admin.students.tests', namedArgs: {'n': '${detail.tests.length}'})),
                    Tab(text: tr('admin.students.attendances', namedArgs: {'n': '${detail.attendances.length}'})),
                    Tab(text: tr('admin.students.dailypoints', namedArgs: {'n': '${detail.dailypoints.length}'})),
                  ],
                ),
              ],
            ),
            body: TabBarView(
              children: [
                _RecordList(
                  count: detail.tests.length,
                  builder: (i) {
                    final t = detail.tests[i];
                    return ListTile(
                      title: Text(t.exam.name),
                      subtitle: Text([
                        formatAdminDate(context, t.createdAt),
                        if (t.isClosed && t.questionCount > 0)
                          tr('admin.results.correctOf', namedArgs: {
                            'correct': '${t.correctCount}',
                            'total': '${t.questionCount}',
                          }),
                        if (t.excludeFromAverage) tr('admin.exams.excluded'),
                      ].join(' · ')),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (t.isClosed) Text(formatScore(t.score), style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(width: 8),
                          StatusTag(status: t.status),
                        ],
                      ),
                      onTap: t.status == 'finished' ? () => context.go('/admin/exams/${t.examId}/tests/${t.id}') : null,
                    );
                  },
                ),
                _RecordList(
                  count: detail.attendances.length,
                  builder: (i) {
                    final a = detail.attendances[i];
                    final present = a.status == 'present';
                    return ListTile(
                      leading: Icon(
                        present ? Icons.check_circle : Icons.cancel,
                        color: present ? Colors.green : Theme.of(context).colorScheme.error,
                      ),
                      title: Text(a.classe.summary.isEmpty ? a.classeId : a.classe.summary),
                      subtitle: Text(formatAdminDate(context, a.createdAt)),
                      trailing: Text(tr('admin.attendance.${a.status}')),
                    );
                  },
                ),
                _RecordList(
                  count: detail.dailypoints.length,
                  builder: (i) {
                    final d = detail.dailypoints[i];
                    return ListTile(
                      title: Text(d.classe.summary.isEmpty ? d.classeId : d.classe.summary),
                      subtitle: Text(formatAdminDate(context, d.createdAt)),
                      trailing: Text('${d.point} / 20', style: Theme.of(context).textTheme.titleMedium),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RecordList extends StatelessWidget {
  const _RecordList({required this.count, required this.builder});

  final int count;
  final Widget Function(int index) builder;

  @override
  Widget build(BuildContext context) {
    if (count == 0) return AdminEmptyState(message: tr('admin.common.noRecords'));
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: count,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, i) => builder(i),
    );
  }
}

class _StatsPanel extends StatelessWidget {
  const _StatsPanel({required this.stats});

  final StudentStatsModel? stats;

  @override
  Widget build(BuildContext context) {
    final s = stats;
    if (s == null) return Text(tr('admin.stats.none'));
    final items = [
      (tr('admin.stats.finalAverage'), formatScore(s.finalAverage), true),
      (tr('admin.stats.testesAverage'), formatScore(s.testesAverage), false),
      (
        tr('admin.stats.attendances'),
        '${s.attendancesPercent.toStringAsFixed(0)}% (${s.attendancesCountPresent}/${s.attendancesCountAll})',
        false,
      ),
      (tr('admin.stats.dailypointsAverage'), formatScore(s.dailypointsAverage), false),
      (tr('admin.stats.dailypointsBonus'), formatScore(s.dailypointsAverageFinal), false),
    ];
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final (label, value, highlight) in items)
          Container(
            width: 180,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: highlight ? colors.primaryContainer : colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: text.titleLarge),
                Text(label, style: text.bodySmall),
              ],
            ),
          ),
      ],
    );
  }
}
