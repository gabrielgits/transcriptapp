import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';

import '../../domain/models/user_account_model.dart';
import '../view_models/admin_accounts_view_model.dart';
import '../view_models/admin_session_view_model.dart';
import '../widgets/account_actions.dart';
import '../widgets/account_form_dialog.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';
import '../widgets/course_selector.dart';
import '../widgets/status_chips.dart';

class AdminStudentsScreen extends StatelessWidget {
  const AdminStudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CourseScopedView(builder: (context, course) => _StudentsList(course: course));
  }
}

class _StudentsList extends ConsumerStatefulWidget {
  const _StudentsList({required this.course});

  final CourseModel course;

  @override
  ConsumerState<_StudentsList> createState() => _StudentsListState();
}

class _StudentsListState extends ConsumerState<_StudentsList> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final courseId = widget.course.id;
    final isAdmin = ref.watch(staffIdentityProvider)?.isAdmin ?? false;
    final stats = ref.watch(courseStatsProvider(courseId)).valueOrNull ?? const {};
    return AdminPage(
      toolbar: [
        const CourseSelector(),
        AdminSearchField(onChanged: (q) => setState(() => _query = q)),
        FilledButton.icon(
          key: const ValueKey('student-add'),
          onPressed: () => showAccountFormDialog(context, courseId: courseId),
          icon: const Icon(Icons.person_add_alt),
          label: Text(tr('admin.students.create')),
        ),
      ],
      body: AdminAsyncView<List<UserAccountModel>>(
        value: ref.watch(courseStudentsProvider(courseId)),
        onRetry: () => ref.invalidate(courseStudentsProvider(courseId)),
        data: (students) {
          final visible = [
            for (final s in students)
              if (matchesSearch(_query, [s.name, s.phone])) s,
          ];
          if (visible.isEmpty) {
            return AdminEmptyState(
              message: tr(students.isEmpty ? 'admin.students.empty' : 'admin.common.noMatches'),
              icon: Icons.people_outline,
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(courseStatsProvider(courseId));
              return ref.refresh(courseStudentsProvider(courseId).future);
            },
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              itemCount: visible.length,
              itemBuilder: (context, i) {
                final s = visible[i];
                final average = stats[s.id]?.finalAverage;
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(s.name.isEmpty ? '?' : s.name[0].toUpperCase())),
                    title: Text(s.name),
                    subtitle: Text(s.phone),
                    onTap: () => context.go('/admin/students/${s.id}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Tooltip(
                          message: tr('admin.stats.finalAverage'),
                          child: Text(formatScore(average), style: Theme.of(context).textTheme.titleMedium),
                        ),
                        const SizedBox(width: 8),
                        if (!s.isActive) const AccountStatusTag(active: false),
                        AccountActionsMenu(user: s, isAdmin: isAdmin),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
