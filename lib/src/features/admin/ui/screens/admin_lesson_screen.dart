import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:transcriptapp/src/shared/widgets/form_widgets.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import '../../domain/models/admin_views_models.dart';
import '../../domain/models/user_account_model.dart';
import '../view_models/admin_lessons_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_feedback.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';

/// A lesson: take attendance and give daily points.
class AdminLessonScreen extends ConsumerStatefulWidget {
  const AdminLessonScreen({super.key, required this.lessonId});

  final String lessonId;

  @override
  ConsumerState<AdminLessonScreen> createState() => _AdminLessonScreenState();
}

class _AdminLessonScreenState extends ConsumerState<AdminLessonScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final lessonId = widget.lessonId;
    return AdminAsyncView<LessonRosterModel>(
      value: ref.watch(lessonRosterProvider(lessonId)),
      onRetry: () => ref.invalidate(lessonRosterProvider(lessonId)),
      data: (roster) {
        final header = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeroCard(
              style: HeroStyle.dark,
              label: formatAdminDate(context, roster.lesson.date),
              trailing: const Icon(Icons.event_note_rounded),
              value: Text(roster.lesson.summary, style: context.text.headlineSmall!.copyWith(color: Colors.white)),
              caption: Text(tr('admin.lessons.studentsCount', namedArgs: {'n': '${roster.students.length}'})),
            ),
            const SizedBox(height: AppSpacing.xl),
            SegmentedTabs(
              labels: [tr('admin.attendance.title'), tr('admin.dailypoints.title')],
              selected: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        );
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 900 + adminGutter(context) * 2),
            child: roster.students.isEmpty
                ? ListView(
                    padding: adminListPadding(context, top: AppSpacing.lg),
                    children: [
                      header,
                      AdminEmptyState(message: tr('admin.students.empty'), icon: Icons.people_outline_rounded),
                    ],
                  )
                : _tab == 0
                    ? _AttendanceTab(key: const ValueKey('tab-attendance'), lessonId: lessonId, roster: roster, header: header)
                    : _DailypointsTab(key: const ValueKey('tab-dailypoints'), lessonId: lessonId, roster: roster, header: header),
          ),
        );
      },
    );
  }
}

/// Floating bar with the save button of a sheet.
class _SaveBar extends StatelessWidget {
  const _SaveBar({required this.saving, required this.onSave, required this.info, this.saveKey});

  final bool saving;
  final VoidCallback onSave;
  final String info;
  final Key? saveKey;

  @override
  Widget build(BuildContext context) {
    final g = adminGutter(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(g, AppSpacing.sm, g, AppSpacing.lg),
        child: Container(
          padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.sm, AppSpacing.sm, AppSpacing.sm),
          decoration: BoxDecoration(
            color: context.palette.ink,
            borderRadius: AppRadius.lgAll,
            boxShadow: AppShadows.soft(context.brightness),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(info, style: context.text.bodyMedium!.copyWith(color: Colors.white.withValues(alpha: 0.85))),
              ),
              FilledButton.icon(
                key: saveKey,
                onPressed: saving ? null : onSave,
                icon: saving
                    ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.save_rounded, size: 20),
                label: Text(tr('admin.common.saveAll')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AttendanceTab extends ConsumerStatefulWidget {
  const _AttendanceTab({super.key, required this.lessonId, required this.roster, required this.header});

  final String lessonId;
  final LessonRosterModel roster;
  final Widget header;

  @override
  ConsumerState<_AttendanceTab> createState() => _AttendanceTabState();
}

class _AttendanceTabState extends ConsumerState<_AttendanceTab> {
  bool _saving = false;

  Future<void> _save() async {
    setState(() => _saving = true);
    final result = await ref.read(attendanceSheetProvider(widget.lessonId).notifier).save();
    if (!mounted) return;
    setState(() => _saving = false);
    showResult(context, result, successKey: 'admin.attendance.saved');
  }

  @override
  Widget build(BuildContext context) {
    final sheet = ref.watch(attendanceSheetProvider(widget.lessonId)).valueOrNull;
    if (sheet == null) return const LoadingState();
    final notifier = ref.read(attendanceSheetProvider(widget.lessonId).notifier);
    final present = sheet.values.where((s) => s == 'present').length;
    final students = widget.roster.students;
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: adminListPadding(context, top: AppSpacing.lg).copyWith(bottom: AppSpacing.lg),
            itemCount: students.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    widget.header,
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        AppButton(
                          label: tr('admin.attendance.allPresent'),
                          icon: Icons.done_all_rounded,
                          variant: AppButtonVariant.secondary,
                          onPressed: () => notifier.markAll('present'),
                        ),
                        AppButton(
                          label: tr('admin.attendance.allAbsent'),
                          icon: Icons.remove_done_rounded,
                          variant: AppButtonVariant.secondary,
                          onPressed: () => notifier.markAll('absent'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                );
              }
              final s = students[index - 1];
              final status = sheet[s.id] ?? 'present';
              return _StudentRow(
                student: s,
                saved: widget.roster.attendances.containsKey(s.id),
                trailing: _PresenceToggle(
                  key: ValueKey('attendance-${s.id}'),
                  status: status,
                  onChanged: (v) => notifier.setStatus(s.id, v),
                ),
              );
            },
          ),
        ),
        _SaveBar(
          saveKey: const ValueKey('attendance-save'),
          saving: _saving,
          onSave: _save,
          info: tr('admin.attendance.summary', namedArgs: {'present': '$present', 'total': '${sheet.length}'}),
        ),
      ],
    );
  }
}

class _DailypointsTab extends ConsumerStatefulWidget {
  const _DailypointsTab({super.key, required this.lessonId, required this.roster, required this.header});

  final String lessonId;
  final LessonRosterModel roster;
  final Widget header;

  @override
  ConsumerState<_DailypointsTab> createState() => _DailypointsTabState();
}

class _DailypointsTabState extends ConsumerState<_DailypointsTab> {
  bool _saving = false;

  Future<void> _save() async {
    setState(() => _saving = true);
    final result = await ref.read(dailypointSheetProvider(widget.lessonId).notifier).save();
    if (!mounted) return;
    setState(() => _saving = false);
    showResult(context, result, successKey: 'admin.dailypoints.saved');
  }

  @override
  Widget build(BuildContext context) {
    final sheet = ref.watch(dailypointSheetProvider(widget.lessonId)).valueOrNull;
    if (sheet == null) return const LoadingState();
    final notifier = ref.read(dailypointSheetProvider(widget.lessonId).notifier);
    final students = widget.roster.students;
    final graded = sheet.values.whereType<int>().length;
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: adminListPadding(context, top: AppSpacing.lg).copyWith(bottom: AppSpacing.lg),
            itemCount: students.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) return widget.header;
              final s = students[index - 1];
              return _StudentRow(
                student: s,
                saved: widget.roster.dailypoints.containsKey(s.id),
                trailing: _PointField(
                  key: ValueKey('point-${s.id}'),
                  initial: sheet[s.id],
                  onChanged: (v) => notifier.setPoint(s.id, v),
                ),
              );
            },
          ),
        ),
        _SaveBar(
          saveKey: const ValueKey('dailypoints-save'),
          saving: _saving,
          onSave: _save,
          info: tr('admin.dailypoints.summary', namedArgs: {'graded': '$graded', 'total': '${sheet.length}'}),
        ),
      ],
    );
  }
}

/// Integer 0–20 input; empty = not graded.
class _PointField extends StatefulWidget {
  const _PointField({super.key, required this.initial, required this.onChanged});

  final int? initial;
  final ValueChanged<int?> onChanged;

  @override
  State<_PointField> createState() => _PointFieldState();
}

class _PointFieldState extends State<_PointField> {
  late final _controller = TextEditingController(text: widget.initial?.toString() ?? '');
  String? _error;

  @override
  void didUpdateWidget(covariant _PointField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sheet reloaded from the server after saving.
    final text = widget.initial?.toString() ?? '';
    if (widget.initial != oldWidget.initial && _controller.text != text && _error == null) {
      _controller.text = text;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changed(String value) {
    if (value.isEmpty) {
      setState(() => _error = null);
      widget.onChanged(null);
      return;
    }
    final point = int.tryParse(value);
    if (point == null || point < 0 || point > 20) {
      setState(() => _error = tr('admin.validation.point'));
      return;
    }
    setState(() => _error = null);
    widget.onChanged(point);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: TextField(
        controller: _controller,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(2)],
        textAlign: TextAlign.center,
        style: context.text.titleMedium,
        decoration: InputDecoration(
          isDense: true,
          hintText: '0–20',
          suffixText: '/20',
          errorText: _error,
          errorMaxLines: 2,
        ),
        onChanged: _changed,
      ),
    );
  }
}

class _StudentRow extends StatelessWidget {
  const _StudentRow({required this.student, required this.saved, required this.trailing});

  final UserAccountModel student;
  final bool saved;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: AppCard(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 12),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          runSpacing: AppSpacing.sm,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 200),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppAvatar(name: student.name, photo: student.photo, radius: 20),
                  const SizedBox(width: AppSpacing.md),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(student.name, style: context.text.titleSmall),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            saved ? Icons.cloud_done_rounded : Icons.cloud_off_rounded,
                            size: 14,
                            color: saved ? context.palette.success : context.palette.muted,
                          ),
                          const SizedBox(width: 4),
                          Text(tr(saved ? 'admin.lessons.saved' : 'admin.lessons.notSaved'), style: context.text.bodySmall),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}

/// Present / absent toggle in the template's segmented style.
class _PresenceToggle extends StatelessWidget {
  const _PresenceToggle({super.key, required this.status, required this.onChanged});

  final String status;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    Widget option(String value, IconData icon, String label, Color color) {
      final selected = status == value;
      return Material(
        color: selected ? color : p.cardMuted,
        borderRadius: AppRadius.smAll,
        child: InkWell(
          borderRadius: AppRadius.smAll,
          onTap: () => onChanged(value),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: selected ? Colors.white : p.muted),
                const SizedBox(width: 6),
                Text(label, style: context.text.labelLarge!.copyWith(color: selected ? Colors.white : p.muted)),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        option('present', Icons.check_rounded, tr('admin.attendance.present'), p.success),
        const SizedBox(width: AppSpacing.sm),
        option('absent', Icons.close_rounded, tr('admin.attendance.absent'), p.danger),
      ],
    );
  }
}
