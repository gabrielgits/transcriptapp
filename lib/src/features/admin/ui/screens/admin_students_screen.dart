import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/score.dart';
import 'package:transcriptapp/src/utils/settle.dart';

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
        AdminAddButton(
          key: const ValueKey('student-add'),
          onPressed: () => showAccountFormDialog(context, courseId: courseId),
          icon: Icons.person_add_alt_1_rounded,
          label: tr('admin.students.create'),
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
          return AdminCardList(
            onRefresh: () async {
              ref.invalidate(courseStatsProvider(courseId));
              await settle(ref.refresh(courseStudentsProvider(courseId).future));
            },
            itemCount: visible.length,
            itemBuilder: (context, i) {
              final s = visible[i];
              final average = stats[s.id]?.finalAverage;
              return ListRowCard(
                leading: AppAvatar(name: s.name, photo: s.photo, radius: 23),
                title: s.name,
                subtitle: s.phone,
                onTap: () => context.go('/admin/students/${s.id}'),
                value: formatScore(average),
                valueColor: average == null ? null : scoreColor(context, average),
                caption: s.isActive ? tr('admin.stats.finalAverageShort') : null,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!s.isActive) const AccountStatusTag(active: false),
                    AccountActionsMenu(user: s, isAdmin: isAdmin),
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
