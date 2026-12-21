import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/lesson_model.dart';
import '../view_models/admin_lessons_view_model.dart';
import 'admin_feedback.dart';
import 'admin_formatters.dart';

Future<void> showLessonFormDialog(BuildContext context, {required String courseId, LessonModel? lesson}) {
  return showDialog<void>(context: context, builder: (_) => _LessonFormDialog(courseId: courseId, lesson: lesson));
}

class _LessonFormDialog extends ConsumerStatefulWidget {
  const _LessonFormDialog({required this.courseId, this.lesson});

  final String courseId;
  final LessonModel? lesson;

  @override
  ConsumerState<_LessonFormDialog> createState() => _LessonFormDialogState();
}

class _LessonFormDialogState extends ConsumerState<_LessonFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _summary = TextEditingController(text: widget.lesson?.summary);
  late DateTime _date = widget.lesson?.date.toLocal() ?? DateUtils.dateOnly(DateTime.now());
  bool _saving = false;

  @override
  void dispose() {
    _summary.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final controller = ref.read(lessonsControllerProvider.notifier);
    final lesson = widget.lesson;
    final result = lesson == null
        ? await controller.create(courseId: widget.courseId, summary: _summary.text, date: _date)
        : await controller.edit(lesson, summary: _summary.text, date: _date);
    if (!mounted) return;
    setState(() => _saving = false);
    if (showResult(context, result, successKey: 'admin.common.saved')) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(tr(widget.lesson == null ? 'admin.lessons.create' : 'admin.lessons.edit')),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const ValueKey('lesson-summary'),
                controller: _summary,
                autofocus: true,
                maxLength: 256,
                maxLines: 3,
                minLines: 1,
                decoration: InputDecoration(labelText: tr('admin.lessons.summary')),
                validator: (v) => (v ?? '').trim().isEmpty ? tr('admin.validation.required') : null,
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event),
                title: Text(tr('admin.lessons.date')),
                subtitle: Text(formatAdminDate(context, _date)),
                trailing: TextButton(onPressed: _pickDate, child: Text(tr('admin.common.change'))),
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
          key: const ValueKey('lesson-save'),
          onPressed: _saving ? null : _submit,
          child: _saving
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(tr('admin.common.save')),
        ),
      ],
    );
  }
}
