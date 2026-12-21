import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/admin_exam_model.dart';
import '../../domain/models/lesson_model.dart';
import '../view_models/admin_exams_view_model.dart';
import '../view_models/admin_lessons_view_model.dart';
import 'admin_feedback.dart';
import 'admin_formatters.dart';

/// Create ([exam] == null) or edit an exam. Creating publishes it as `pending`.
/// Resolves to the id of the created exam (or `null`).
Future<String?> showExamFormDialog(BuildContext context, {required String courseId, AdminExamModel? exam}) {
  return showDialog<String>(context: context, builder: (_) => _ExamFormDialog(courseId: courseId, exam: exam));
}

class _ExamFormDialog extends ConsumerStatefulWidget {
  const _ExamFormDialog({required this.courseId, this.exam});

  final String courseId;
  final AdminExamModel? exam;

  @override
  ConsumerState<_ExamFormDialog> createState() => _ExamFormDialogState();
}

class _ExamFormDialogState extends ConsumerState<_ExamFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.exam?.name);
  late final _time = TextEditingController(text: '${widget.exam?.time ?? 30}');
  late String? _lessonId = widget.exam?.classeId;
  late bool _exclude = widget.exam?.excludeFromAverage ?? false;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _time.dispose();
    super.dispose();
  }

  Future<void> _submit(List<LessonModel> lessons) async {
    if (!_formKey.currentState!.validate()) return;
    final lesson = lessons.where((l) => l.id == _lessonId).firstOrNull;
    if (lesson == null) return;
    setState(() => _saving = true);
    final controller = ref.read(examsControllerProvider.notifier);
    final time = int.parse(_time.text);
    final exam = widget.exam;
    String? createdId;
    final bool ok;
    if (exam == null) {
      final result = await controller.create(
        courseId: widget.courseId,
        name: _name.text,
        lesson: lesson,
        time: time,
        excludeFromAverage: _exclude,
      );
      if (!mounted) return;
      ok = showResult(context, result, successKey: 'admin.exams.created');
      if (result case Ok<String>(:final value)) createdId = value;
    } else {
      final result = await controller.edit(
        exam,
        name: _name.text,
        lesson: lesson,
        time: time,
        excludeFromAverage: _exclude,
      );
      if (!mounted) return;
      ok = showResult(context, result, successKey: 'admin.common.saved');
    }
    setState(() => _saving = false);
    if (ok) Navigator.of(context).pop(createdId);
  }

  @override
  Widget build(BuildContext context) {
    final lessonsAsync = ref.watch(courseLessonsProvider(widget.courseId));
    final lessons = lessonsAsync.valueOrNull ?? const <LessonModel>[];
    return AlertDialog(
      title: Text(tr(widget.exam == null ? 'admin.exams.create' : 'admin.exams.edit')),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                key: const ValueKey('exam-name'),
                controller: _name,
                autofocus: true,
                maxLength: 128,
                decoration: InputDecoration(labelText: tr('admin.exams.name')),
                validator: (v) => (v ?? '').trim().isEmpty ? tr('admin.validation.required') : null,
              ),
              if (lessonsAsync.isLoading)
                const LinearProgressIndicator()
              else if (lessons.isEmpty)
                Text(tr('admin.exams.needLesson'), style: TextStyle(color: Theme.of(context).colorScheme.error))
              else
                DropdownButtonFormField<String>(
                  key: const ValueKey('exam-lesson'),
                  initialValue: lessons.any((l) => l.id == _lessonId) ? _lessonId : null,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: tr('admin.exams.lesson')),
                  items: [
                    for (final l in lessons)
                      DropdownMenuItem(
                        value: l.id,
                        child:
                            Text('${formatAdminDate(context, l.date)} · ${l.summary}', overflow: TextOverflow.ellipsis),
                      ),
                  ],
                  validator: (v) => v == null ? tr('admin.validation.required') : null,
                  onChanged: (v) => setState(() => _lessonId = v),
                ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('exam-time'),
                controller: _time,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
                decoration: InputDecoration(labelText: tr('admin.exams.time'), suffixText: 'min'),
                validator: (v) {
                  final n = int.tryParse(v ?? '');
                  return n == null || n < 1 || n > 600 ? tr('admin.validation.time') : null;
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _exclude,
                onChanged: (v) => setState(() => _exclude = v),
                title: Text(tr('admin.exams.excludeFromAverage')),
                subtitle: Text(tr('admin.exams.excludeFromAverageHint')),
              ),
              if (widget.exam == null)
                Card(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline),
                        const SizedBox(width: 12),
                        Expanded(child: Text(tr('admin.exams.publishHint'))),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: Text(tr('admin.common.cancel')),
        ),
        FilledButton(
          key: const ValueKey('exam-save'),
          onPressed: _saving || lessons.isEmpty ? null : () => _submit(lessons),
          child: _saving
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(tr(widget.exam == null ? 'admin.exams.publish' : 'admin.common.save')),
        ),
      ],
    );
  }
}
