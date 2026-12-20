import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';

import '../../domain/models/lesson_model.dart';
import '../view_models/admin_lessons_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_feedback.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';
import '../widgets/course_selector.dart';
import '../widgets/lesson_form_dialog.dart';

class AdminLessonsScreen extends StatelessWidget {
  const AdminLessonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CourseScopedView(builder: (context, course) => _LessonsList(course: course));
  }
}

class _LessonsList extends ConsumerStatefulWidget {
  const _LessonsList({required this.course});

  final CourseModel course;

  @override
  ConsumerState<_LessonsList> createState() => _LessonsListState();
}

class _LessonsListState extends ConsumerState<_LessonsList> {
  String _query = '';

  Future<void> _delete(LessonModel lesson) async {
    final ok = await confirmAction(
      context,
      title: tr('admin.lessons.delete'),
      message: tr('admin.lessons.deleteConfirm', namedArgs: {'name': lesson.summary}),
      confirmLabel: tr('admin.common.delete'),
      destructive: true,
    );
    if (!ok || !mounted) return;
    final result = await ref.read(lessonsControllerProvider.notifier).delete(lesson);
    if (mounted) showResult(context, result, successKey: 'admin.common.deleted');
  }

  @override
  Widget build(BuildContext context) {
    final courseId = widget.course.id;
    return AdminPage(
      toolbar: [
        const CourseSelector(),
        AdminSearchField(onChanged: (q) => setState(() => _query = q)),
        FilledButton.icon(
          key: const ValueKey('lesson-add'),
          onPressed: () => showLessonFormDialog(context, courseId: courseId),
          icon: const Icon(Icons.add),
          label: Text(tr('admin.lessons.create')),
        ),
      ],
      body: AdminAsyncView<List<LessonModel>>(
        value: ref.watch(courseLessonsProvider(courseId)),
        onRetry: () => ref.invalidate(courseLessonsProvider(courseId)),
        data: (lessons) {
          final visible = [
            for (final l in lessons)
              if (matchesSearch(_query, [l.summary])) l,
          ];
          if (visible.isEmpty) {
            return AdminEmptyState(
              message: tr(lessons.isEmpty ? 'admin.lessons.empty' : 'admin.common.noMatches'),
              icon: Icons.event_note_outlined,
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: visible.length,
            itemBuilder: (context, i) {
              final lesson = visible[i];
              return Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.event_note_outlined)),
                  title: Text(lesson.summary),
                  subtitle: Text(formatAdminDate(context, lesson.date)),
                  onTap: () => context.go('/admin/lessons/${lesson.id}'),
                  trailing: PopupMenuButton<String>(
                    tooltip: tr('admin.common.actions'),
                    onSelected: (action) => switch (action) {
                      'edit' => showLessonFormDialog(context, courseId: courseId, lesson: lesson),
                      'delete' => _delete(lesson),
                      _ => null,
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'edit', child: Text(tr('admin.common.edit'))),
                      PopupMenuItem(value: 'delete', child: Text(tr('admin.common.delete'))),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
