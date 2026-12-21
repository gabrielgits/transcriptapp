import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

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
        AdminAddButton(
          key: const ValueKey('lesson-add'),
          onPressed: () => showLessonFormDialog(context, courseId: courseId),
          label: tr('admin.lessons.create'),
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
          return AdminCardList(
            itemCount: visible.length,
            itemBuilder: (context, i) {
              final lesson = visible[i];
              return ListRowCard(
                leading: _DateBadge(date: lesson.date),
                title: lesson.summary,
                subtitle: formatAdminDate(context, lesson.date),
                onTap: () => context.go('/admin/lessons/${lesson.id}'),
                trailing: AdminActionsMenu(
                  onSelected: (action) => switch (action) {
                    'edit' => showLessonFormDialog(context, courseId: courseId, lesson: lesson),
                    'delete' => _delete(lesson),
                    _ => null,
                  },
                  items: [
                    ('edit', Icons.edit_outlined, tr('admin.common.edit'), false),
                    ('delete', Icons.delete_outline_rounded, tr('admin.common.delete'), true),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Day and month in a pastel square.
class _DateBadge extends StatelessWidget {
  const _DateBadge({required this.date});

  final DateTime? date;

  @override
  Widget build(BuildContext context) {
    final d = date?.toLocal();
    final locale = context.locale.toString();
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(color: AppTone.blue.background(context.brightness), borderRadius: AppRadius.smAll),
      child: d == null
          ? const Icon(Icons.event_note_rounded, color: AppColors.primary)
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${d.day}', style: context.text.titleMedium!.copyWith(color: AppColors.primaryDark, height: 1)),
                Text(
                  DateFormat.MMM(locale).format(d).toUpperCase(),
                  style: context.text.labelSmall!.copyWith(color: AppColors.primaryDark, fontSize: 10),
                ),
              ],
            ),
    );
  }
}
