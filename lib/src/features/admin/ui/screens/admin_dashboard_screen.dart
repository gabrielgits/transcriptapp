import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/admin_views_models.dart';
import '../view_models/admin_courses_view_model.dart';
import '../view_models/admin_dashboard_view_model.dart';
import '../view_models/admin_session_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';
import '../widgets/status_chips.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staff = ref.watch(staffIdentityProvider);
    final dashboard = ref.watch(adminDashboardProvider);
    return AdminPage(
      header: Row(
        children: [
          Expanded(
            child: Text(
              tr('admin.welcome', namedArgs: {'name': staff?.name ?? ''}),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          IconButton(
            tooltip: tr('admin.common.refresh'),
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(staffCoursesProvider);
              ref.invalidate(adminDashboardProvider);
            },
          ),
        ],
      ),
      body: AdminAsyncView<List<CourseDashboardModel>>(
        value: dashboard,
        onRetry: () => ref.invalidate(adminDashboardProvider),
        data: (cards) => cards.isEmpty
            ? AdminEmptyState(message: tr('admin.courses.noCourses'), icon: Icons.class_outlined)
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: cards.length,
                itemBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _CourseCard(card: cards[i]),
                ),
              ),
      ),
    );
  }
}

class _CourseCard extends ConsumerWidget {
  const _CourseCard({required this.card});

  final CourseDashboardModel card;

  void _open(BuildContext context, WidgetRef ref, String path) {
    ref.read(selectedCourseIdProvider.notifier).select(card.course.id);
    context.go(path);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final course = card.course;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(course.name, style: text.titleLarge),
            Text(
              [
                if (course.room.isNotEmpty) tr('admin.courses.roomValue', namedArgs: {'room': course.room}),
                if (course.teacherName.isNotEmpty) course.teacherName,
              ].join(' · '),
              style: text.bodyMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _Metric(
                  icon: Icons.people_outline,
                  label: tr('admin.dashboard.students'),
                  value: '${card.studentCount}',
                  onTap: () => _open(context, ref, '/admin/students'),
                ),
                _Metric(
                  icon: Icons.quiz_outlined,
                  label: tr('admin.dashboard.openExams'),
                  value: '${card.openExamCount}',
                  onTap: () => _open(context, ref, '/admin/exams'),
                ),
                _Metric(
                  icon: Icons.grade_outlined,
                  label: tr('admin.dashboard.averageFinal'),
                  value: formatScore(card.averageFinal),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(tr('admin.dashboard.latestResults'), style: text.titleSmall),
            const SizedBox(height: 4),
            if (card.latestResults.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(tr('admin.dashboard.noResults'), style: text.bodySmall),
              )
            else
              for (final r in card.latestResults)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(r.studentName.isEmpty ? r.teste.studentId : r.studentName),
                  subtitle: Text('${r.teste.exam.name} · ${formatAdminDateTime(context, r.teste.finishedAt)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(formatScore(r.teste.score), style: text.titleMedium),
                      const SizedBox(width: 8),
                      StatusTag(status: r.teste.status),
                    ],
                  ),
                  onTap: () => _open(context, ref, '/admin/exams/${r.teste.examId}/tests/${r.teste.id}'),
                ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.icon, required this.label, required this.value, this.onTap});

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return SizedBox(
      width: 200,
      child: Material(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(icon, color: colors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(value, style: text.headlineSmall),
                      Text(label, style: text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
