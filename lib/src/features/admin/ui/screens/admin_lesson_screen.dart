import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/admin_views_models.dart';
import '../../domain/models/user_account_model.dart';
import '../view_models/admin_lessons_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_feedback.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';

/// A lesson: take attendance and give daily points.
class AdminLessonScreen extends ConsumerWidget {
  const AdminLessonScreen({super.key, required this.lessonId});

  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AdminAsyncView<LessonRosterModel>(
      value: ref.watch(lessonRosterProvider(lessonId)),
      onRetry: () => ref.invalidate(lessonRosterProvider(lessonId)),
      data: (roster) => DefaultTabController(
        length: 2,
        child: AdminPage(
          header: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(roster.lesson.summary, style: Theme.of(context).textTheme.titleLarge),
              Text(formatAdminDate(context, roster.lesson.date)),
              const SizedBox(height: 8),
              TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: [
                  Tab(key: const ValueKey('tab-attendance'), text: tr('admin.attendance.title')),
                  Tab(key: const ValueKey('tab-dailypoints'), text: tr('admin.dailypoints.title')),
                ],
              ),
            ],
          ),
          body: roster.students.isEmpty
              ? AdminEmptyState(message: tr('admin.students.empty'), icon: Icons.people_outline)
              : TabBarView(
                  children: [
                    _AttendanceTab(lessonId: lessonId, roster: roster),
                    _DailypointsTab(lessonId: lessonId, roster: roster),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Bottom bar with the save button of a sheet.
class _SaveBar extends StatelessWidget {
  const _SaveBar({required this.saving, required this.onSave, required this.info, this.saveKey});

  final bool saving;
  final VoidCallback onSave;
  final String info;
  final Key? saveKey;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Expanded(child: Text(info, style: Theme.of(context).textTheme.bodySmall)),
            FilledButton.icon(
              key: saveKey,
              onPressed: saving ? null : onSave,
              icon: saving
                  ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.save_outlined),
              label: Text(tr('admin.common.saveAll')),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttendanceTab extends ConsumerStatefulWidget {
  const _AttendanceTab({required this.lessonId, required this.roster});

  final String lessonId;
  final LessonRosterModel roster;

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
    if (sheet == null) return const Center(child: CircularProgressIndicator());
    final notifier = ref.read(attendanceSheetProvider(widget.lessonId).notifier);
    final present = sheet.values.where((s) => s == 'present').length;
    final students = widget.roster.students;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Wrap(
            spacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => notifier.markAll('present'),
                icon: const Icon(Icons.done_all),
                label: Text(tr('admin.attendance.allPresent')),
              ),
              OutlinedButton.icon(
                onPressed: () => notifier.markAll('absent'),
                icon: const Icon(Icons.remove_done),
                label: Text(tr('admin.attendance.allAbsent')),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: students.length,
            itemBuilder: (context, i) {
              final s = students[i];
              final status = sheet[s.id] ?? 'present';
              return _StudentRow(
                student: s,
                saved: widget.roster.attendances.containsKey(s.id),
                trailing: SegmentedButton<String>(
                  key: ValueKey('attendance-${s.id}'),
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                      value: 'present',
                      icon: const Icon(Icons.check),
                      label: Text(tr('admin.attendance.present')),
                    ),
                    ButtonSegment(
                      value: 'absent',
                      icon: const Icon(Icons.close),
                      label: Text(tr('admin.attendance.absent')),
                    ),
                  ],
                  selected: {status},
                  onSelectionChanged: (v) => notifier.setStatus(s.id, v.first),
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
  const _DailypointsTab({required this.lessonId, required this.roster});

  final String lessonId;
  final LessonRosterModel roster;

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
    if (sheet == null) return const Center(child: CircularProgressIndicator());
    final notifier = ref.read(dailypointSheetProvider(widget.lessonId).notifier);
    final students = widget.roster.students;
    final graded = sheet.values.whereType<int>().length;
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: students.length,
            itemBuilder: (context, i) {
              final s = students[i];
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
        decoration: InputDecoration(
          isDense: true,
          hintText: '0–20',
          suffixText: '/20',
          errorText: _error,
          border: const OutlineInputBorder(),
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
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          runSpacing: 8,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 200),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    saved ? Icons.cloud_done_outlined : Icons.cloud_off_outlined,
                    size: 18,
                    color: saved ? colors.primary : colors.outline,
                  ),
                  const SizedBox(width: 8),
                  Text(student.name),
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
