import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';

import '../../domain/models/user_account_model.dart';
import '../view_models/admin_courses_view_model.dart';
import 'admin_feedback.dart';

/// Create ([course] == null, admins) or edit a course. Teachers can only edit
/// name and room ([canChangeTeacher] false).
Future<void> showCourseFormDialog(BuildContext context, {CourseModel? course, required bool canChangeTeacher}) {
  return showDialog<void>(
    context: context,
    builder: (_) => _CourseFormDialog(course: course, canChangeTeacher: canChangeTeacher),
  );
}

class _CourseFormDialog extends ConsumerStatefulWidget {
  const _CourseFormDialog({this.course, required this.canChangeTeacher});

  final CourseModel? course;
  final bool canChangeTeacher;

  @override
  ConsumerState<_CourseFormDialog> createState() => _CourseFormDialogState();
}

class _CourseFormDialogState extends ConsumerState<_CourseFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.course?.name);
  late final _room = TextEditingController(text: widget.course?.room);
  late String _teacherId = widget.course?.teacherId ?? '';
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _room.dispose();
    super.dispose();
  }

  Future<void> _submit(List<UserAccountModel> teachers) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final controller = ref.read(coursesControllerProvider.notifier);
    final teacher = teachers.where((t) => t.id == _teacherId).firstOrNull;
    final course = widget.course;
    final result = course == null
        ? await controller.create(name: _name.text, room: _room.text, teacher: teacher)
        : await controller.edit(
            id: course.id,
            name: _name.text,
            room: _room.text,
            changeTeacher: widget.canChangeTeacher && _teacherId != course.teacherId,
            teacher: teacher,
          );
    if (!mounted) return;
    setState(() => _saving = false);
    if (showResult(context, result, successKey: 'admin.common.saved')) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final teachers =
        widget.canChangeTeacher ? ref.watch(teacherOptionsProvider) : const AsyncValue<List<UserAccountModel>>.data([]);
    final teacherList = teachers.valueOrNull ?? const <UserAccountModel>[];
    // Keep the current teacher selectable even if the account was removed.
    final hasCurrent = _teacherId.isEmpty || teacherList.any((t) => t.id == _teacherId);

    return AlertDialog(
      title: Text(tr(widget.course == null ? 'admin.courses.create' : 'admin.courses.edit')),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const ValueKey('course-name'),
                controller: _name,
                autofocus: true,
                maxLength: 128,
                decoration: InputDecoration(labelText: tr('admin.courses.name')),
                validator: (v) => (v ?? '').trim().isEmpty ? tr('admin.validation.required') : null,
              ),
              TextFormField(
                key: const ValueKey('course-room'),
                controller: _room,
                maxLength: 64,
                decoration: InputDecoration(labelText: tr('admin.courses.room')),
              ),
              if (widget.canChangeTeacher)
                teachers.isLoading
                    ? const LinearProgressIndicator()
                    : DropdownButtonFormField<String>(
                        key: const ValueKey('course-teacher'),
                        initialValue: _teacherId,
                        isExpanded: true,
                        decoration: InputDecoration(labelText: tr('admin.courses.teacher')),
                        items: [
                          DropdownMenuItem(value: '', child: Text(tr('admin.courses.noTeacher'))),
                          if (!hasCurrent)
                            DropdownMenuItem(
                              value: _teacherId,
                              child: Text(widget.course?.teacherName ?? _teacherId),
                            ),
                          for (final t in teacherList)
                            DropdownMenuItem(
                              value: t.id,
                              child: Text(
                                '${t.name} (${t.email})${t.isActive ? '' : ' · ${tr('admin.accounts.inactive')}'}',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (v) => setState(() => _teacherId = v ?? ''),
                      )
              else if (widget.course != null)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.person_outline),
                  title: Text(tr('admin.courses.teacher')),
                  subtitle: Text(widget.course!.teacherName),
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
          key: const ValueKey('course-save'),
          onPressed: _saving ? null : () => _submit(teacherList),
          child: _saving
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(tr('admin.common.save')),
        ),
      ],
    );
  }
}
