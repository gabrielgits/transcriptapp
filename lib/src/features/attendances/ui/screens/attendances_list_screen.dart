import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/features/home/ui/widgets/student_page.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/helpers.dart';
import 'package:transcriptapp/src/utils/settle.dart';

import '../../domain/models/attendance_model.dart';
import '../view_models/attendances_view_model.dart';

/// Attendance tab: dark hero with the attendance rate and the lesson log.
class AttendancesListScreen extends ConsumerWidget {
  const AttendancesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final report = ref.watch(getReportAttendancesViewModelProvider).valueOrNull;
    final percent = report?.percent ?? 0;

    return StudentPage(
      title: tr('attendances.title'),
      onRefresh: () async {
        ref.invalidate(getReportAttendancesViewModelProvider);
        ref.invalidate(getAllAttendancesViewModelProvider);
        await settle(ref.read(getAllAttendancesViewModelProvider.future));
      },
      children: [
        HeroCard(
          style: HeroStyle.dark,
          label: tr('attendances.rate'),
          value: BigNumber(percent, decimals: 1, suffix: '%'),
          trailing: Tooltip(
            message: tr('attendances.rateInfo'),
            triggerMode: TooltipTriggerMode.tap,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: AppRadius.smAll,
                border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
              ),
              child: const Icon(Icons.info_outline_rounded, size: 18),
            ),
          ),
          footer: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppProgressBar(value: percent / 100),
              const SizedBox(height: AppSpacing.md),
              Text(
                tr('attendances.summary', namedArgs: {
                  'present': '${report?.countPresent ?? 0}',
                  'absent': '${report?.countAbsent ?? 0}',
                  'all': '${report?.countAll ?? 0}',
                }),
                style: context.text.bodySmall!.copyWith(color: Colors.white.withValues(alpha: 0.75)),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        StatRow(
          children: [
            StatTile(
              icon: Icons.check_rounded,
              tone: AppTone.green,
              label: tr('attendances.countPresent'),
              value: '${report?.countPresent ?? 0}',
            ),
            StatTile(
              icon: Icons.close_rounded,
              tone: AppTone.red,
              label: tr('attendances.countAbsent'),
              value: '${report?.countAbsent ?? 0}',
            ),
          ],
        ),
        SectionHeader(title: tr('attendances.log'), info: tr('attendances.logInfo')),
        AsyncStateView<List<AttendanceModel>>(
          value: ref.watch(getAllAttendancesViewModelProvider),
          errorMessage: errorMessage,
          onRetry: () => ref.invalidate(getAllAttendancesViewModelProvider),
          data: (attendances) => attendances.isEmpty
              ? EmptyState(message: tr('attendances.empty'), icon: Icons.event_busy_rounded)
              : CardColumn(children: [for (final a in attendances) _AttendanceRow(attendance: a)]),
        ),
      ],
    );
  }
}

class _AttendanceRow extends StatelessWidget {
  const _AttendanceRow({required this.attendance});

  final AttendanceModel attendance;

  @override
  Widget build(BuildContext context) {
    final present = attendance.status == 'present';
    final pending = attendance.status == 'pending';
    final tone = pending ? AppTone.yellow : (present ? AppTone.green : AppTone.red);
    final summary = attendance.classe.summary;
    return ListRowCard(
      leading: ToneIcon(
        icon: pending ? Icons.schedule_rounded : (present ? Icons.check_rounded : Icons.close_rounded),
        tone: tone,
        size: 46,
      ),
      title: summary.isEmpty ? tr('attendances.classeNumber') : summary,
      subtitle: dateHelper(date: attendance.createdAt.toString(), format: 'd MMM yyyy • HH:mm'),
      value: tr('status.${attendance.status}'),
      valueColor: tone.color,
    );
  }
}
