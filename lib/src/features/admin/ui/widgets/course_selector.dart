import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';

import '../view_models/admin_courses_view_model.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import 'admin_async_view.dart';
import 'admin_page.dart';

/// Header dropdown choosing the course of the course-scoped sections.
class CourseSelector extends ConsumerWidget {
  const CourseSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(staffCoursesProvider).valueOrNull ?? const <CourseModel>[];
    final selected = ref.watch(selectedCourseProvider).valueOrNull;
    if (courses.isEmpty || selected == null) return const SizedBox.shrink();
    return AdminToolbarField(
      width: 320,
      child: DropdownButtonFormField<String>(
        key: ValueKey('admin-course-selector-${selected.id}'),
        initialValue: selected.id,
        isExpanded: true,
        borderRadius: AppRadius.mdAll,
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        decoration: InputDecoration(
          isDense: true,
          fillColor: context.palette.card,
          labelText: tr('admin.courses.course'),
          prefixIcon: const Icon(Icons.class_outlined, size: 20),
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        ),
        items: [
          for (final c in courses)
            DropdownMenuItem(
              value: c.id,
              child: Text(c.room.isEmpty ? c.name : '${c.name} · ${c.room}', overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: (id) => ref.read(selectedCourseIdProvider.notifier).select(id),
      ),
    );
  }
}

/// Resolves the selected course and builds [builder] with it; handles the
/// loading, error and "no courses" states of every course-scoped section.
class CourseScopedView extends ConsumerWidget {
  const CourseScopedView({super.key, required this.builder});

  final Widget Function(BuildContext context, CourseModel course) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AdminAsyncView<CourseModel?>(
      value: ref.watch(selectedCourseProvider),
      onRetry: () => ref.invalidate(staffCoursesProvider),
      data: (course) => course == null
          ? AdminEmptyState(message: tr('admin.courses.noCourses'), icon: Icons.class_outlined)
          : builder(context, course),
    );
  }
}
