import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import '../view_models/admin_courses_view_model.dart';
import '../view_models/admin_session_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_feedback.dart';
import '../widgets/admin_page.dart';
import '../widgets/course_form_dialog.dart';

class AdminCoursesScreen extends ConsumerStatefulWidget {
  const AdminCoursesScreen({super.key});

  @override
  ConsumerState<AdminCoursesScreen> createState() => _AdminCoursesScreenState();
}

class _AdminCoursesScreenState extends ConsumerState<AdminCoursesScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final isAdmin = ref.watch(staffIdentityProvider)?.isAdmin ?? false;
    return AdminPage(
      toolbar: [
        AdminSearchField(onChanged: (q) => setState(() => _query = q)),
        if (isAdmin)
          AdminAddButton(
            key: const ValueKey('course-add'),
            onPressed: () => showCourseFormDialog(context, canChangeTeacher: true),
            label: tr('admin.courses.create'),
          ),
      ],
      body: AdminAsyncView<List<CourseModel>>(
        value: ref.watch(staffCoursesProvider),
        onRetry: () => ref.invalidate(staffCoursesProvider),
        data: (courses) {
          final visible = [
            for (final c in courses)
              if (matchesSearch(_query, [c.name, c.room, c.teacherName, c.teacherEmail])) c,
          ];
          if (visible.isEmpty) {
            return AdminEmptyState(
              message: tr(courses.isEmpty ? 'admin.courses.noCourses' : 'admin.common.noMatches'),
              icon: Icons.class_outlined,
            );
          }
          return AdminCardList(
            itemCount: visible.length,
            itemBuilder: (context, i) => _CourseTile(course: visible[i], isAdmin: isAdmin),
          );
        },
      ),
    );
  }
}

class _CourseTile extends ConsumerWidget {
  const _CourseTile({required this.course, required this.isAdmin});

  final CourseModel course;
  final bool isAdmin;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await confirmAction(
      context,
      title: tr('admin.courses.delete'),
      message: tr('admin.courses.deleteConfirm', namedArgs: {'name': course.name}),
      confirmLabel: tr('admin.common.delete'),
      destructive: true,
    );
    if (!ok || !context.mounted) return;
    final result = await ref.read(coursesControllerProvider.notifier).delete(course.id);
    if (context.mounted) showResult(context, result, successKey: 'admin.common.deleted');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListRowCard(
      leading: const ToneIcon(icon: Icons.class_rounded, tone: AppTone.orange, size: 46),
      title: course.name,
      subtitle: [
        if (course.room.isNotEmpty) tr('admin.courses.roomValue', namedArgs: {'room': course.room}),
        course.teacherName.isEmpty ? tr('admin.courses.noTeacher') : course.teacherName,
      ].join(' • '),
      onTap: () {
        ref.read(selectedCourseIdProvider.notifier).select(course.id);
        context.go('/admin/students');
      },
      trailing: AdminActionsMenu(
        onSelected: (action) => switch (action) {
          'edit' => showCourseFormDialog(context, course: course, canChangeTeacher: isAdmin),
          'delete' => _delete(context, ref),
          _ => null,
        },
        items: [
          ('edit', Icons.edit_outlined, tr('admin.common.edit'), false),
          if (isAdmin) ('delete', Icons.delete_outline_rounded, tr('admin.common.delete'), true),
        ],
      ),
    );
  }
}
