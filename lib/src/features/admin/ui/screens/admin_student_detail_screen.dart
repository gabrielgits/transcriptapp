import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/attendances/domain/models/attendance_model.dart';
import 'package:transcriptapp/src/features/dailypoints/domain/models/dailypoint_model.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/score.dart';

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
class AdminStudentDetailScreen extends ConsumerStatefulWidget {
  const AdminStudentDetailScreen({super.key, required this.studentId});

  final String studentId;

  @override
  ConsumerState<AdminStudentDetailScreen> createState() => _AdminStudentDetailScreenState();
}

class _AdminStudentDetailScreenState extends ConsumerState<AdminStudentDetailScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final isAdmin = ref.watch(staffIdentityProvider)?.isAdmin ?? false;
    return AdminAsyncView<StudentDetailModel>(
      value: ref.watch(studentDetailProvider(widget.studentId)),
      onRetry: () => ref.invalidate(studentDetailProvider(widget.studentId)),
      data: (detail) {
        final s = detail.student;
        final stats = detail.stats;
        final records = switch (_tab) {
          0 => [for (final t in detail.tests) _testRow(context, t)],
          1 => [for (final a in detail.attendances) _attendanceRow(context, a)],
          _ => [for (final d in detail.dailypoints) _pointRow(context, d)],
        };
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: AppSpacing.contentMaxWidth + adminGutter(context) * 2),
            child: ListView(
              padding: adminListPadding(context, top: AppSpacing.lg),
              children: [
                HeroCard(
                  style: HeroStyle.dark,
                  header: Container(
                    padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
                    decoration: BoxDecoration(color: context.palette.card, borderRadius: AppRadius.lgAll),
                    child: Row(
                      children: [
                        AppAvatar(name: s.name, photo: s.photo, radius: 22),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.name, style: context.text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                              Text(s.phone, style: context.text.bodySmall),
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
                  ),
                  label: tr('admin.stats.finalAverage'),
                  value: stats == null
                      ? Text(tr('admin.stats.none'), style: context.text.titleMedium!.copyWith(color: Colors.white))
                      : BigNumber(stats.finalAverage, suffix: tr('home.outOf20')),
                  caption: stats == null
                      ? null
                      : Text(tr('admin.stats.bonusCaption', namedArgs: {'bonus': formatScore(stats.dailypointsAverageFinal)})),
                ),
                if (stats != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  _StatsTiles(stats: stats),
                ],
                const SizedBox(height: AppSpacing.xl),
                SegmentedTabs(
                  labels: [
                    tr('admin.students.tests', namedArgs: {'n': '${detail.tests.length}'}),
                    tr('admin.students.attendances', namedArgs: {'n': '${detail.attendances.length}'}),
                    tr('admin.students.dailypoints', namedArgs: {'n': '${detail.dailypoints.length}'}),
                  ],
                  selected: _tab,
                  onChanged: (i) => setState(() => _tab = i),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (records.isEmpty)
                  AdminEmptyState(message: tr('admin.common.noRecords'))
                else
                  ResponsiveCardGrid(minItemWidth: 440, children: records),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _testRow(BuildContext context, TesteModel t) {
    final (tone, icon) = statusStyle(t.status);
    return ListRowCard(
      leading: ToneIcon(icon: icon, tone: tone, size: 46),
      title: t.exam.name,
      subtitle: [
        formatAdminDate(context, t.createdAt),
        if (t.isClosed && (t.questionCount) > 0)
          tr('admin.results.correctOf', namedArgs: {'correct': '${t.correctCount}', 'total': '${t.questionCount}'}),
        if (t.excludeFromAverage) tr('admin.exams.excluded'),
      ].join(' • '),
      value: t.isClosed ? formatScore(t.score) : null,
      valueColor: t.isClosed ? scoreColor(context, t.score) : null,
      trailing: t.isClosed ? null : StatusTag(status: t.status),
      onTap: t.status == 'finished' ? () => context.go('/admin/exams/${t.examId}/tests/${t.id}') : null,
    );
  }

  Widget _attendanceRow(BuildContext context, AttendanceModel a) {
    final present = a.status == 'present';
    final tone = present ? AppTone.green : AppTone.red;
    final summary = a.classe.summary;
    return ListRowCard(
      leading: ToneIcon(icon: present ? Icons.check_rounded : Icons.close_rounded, tone: tone, size: 46),
      title: summary.isEmpty ? a.classeId : summary,
      subtitle: formatAdminDate(context, a.createdAt),
      value: tr('admin.attendance.${a.status}'),
      valueColor: tone.color,
    );
  }

  Widget _pointRow(BuildContext context, DailypointModel d) {
    final summary = d.classe.summary;
    final point = d.point;
    return ListRowCard(
      leading: const ToneIcon(icon: Icons.star_rounded, tone: AppTone.orange, size: 46),
      title: summary.isEmpty ? d.classeId : summary,
      subtitle: formatAdminDate(context, d.createdAt),
      value: '$point',
      valueColor: scoreColor(context, point.toDouble()),
      caption: '/ 20',
    );
  }
}

class _StatsTiles extends StatelessWidget {
  const _StatsTiles({required this.stats});

  final StudentStatsModel stats;

  @override
  Widget build(BuildContext context) {
    return StatRow(
      children: [
        StatTile(
          icon: Icons.quiz_rounded,
          tone: AppTone.pink,
          label: tr('admin.stats.testesAverage'),
          value: formatScore(stats.testesAverage),
          suffix: '/ 20',
        ),
        StatTile(
          icon: Icons.event_available_rounded,
          tone: percentTone(stats.attendancesPercent),
          label: tr('admin.stats.attendances'),
          value: stats.attendancesPercent.toStringAsFixed(0),
          suffix: '% (${stats.attendancesCountPresent}/${stats.attendancesCountAll})',
        ),
        StatTile(
          icon: Icons.star_rounded,
          tone: AppTone.orange,
          label: tr('admin.stats.dailypointsAverage'),
          value: formatScore(stats.dailypointsAverage),
          suffix: '/ 20',
        ),
      ],
    );
  }
}
