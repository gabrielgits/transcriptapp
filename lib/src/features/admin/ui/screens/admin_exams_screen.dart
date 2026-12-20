import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';

import '../../domain/models/admin_exam_model.dart';
import '../view_models/admin_exams_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';
import '../widgets/course_selector.dart';
import '../widgets/exam_form_dialog.dart';
import '../widgets/status_chips.dart';

class AdminExamsScreen extends StatelessWidget {
  const AdminExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CourseScopedView(builder: (context, course) => _ExamsList(course: course));
  }
}

class _ExamsList extends ConsumerStatefulWidget {
  const _ExamsList({required this.course});

  final CourseModel course;

  @override
  ConsumerState<_ExamsList> createState() => _ExamsListState();
}

class _ExamsListState extends ConsumerState<_ExamsList> {
  String _query = '';
  String? _status;

  Future<void> _create() async {
    final id = await showExamFormDialog(context, courseId: widget.course.id);
    if (id != null && mounted) context.go('/admin/exams/$id');
  }

  @override
  Widget build(BuildContext context) {
    final courseId = widget.course.id;
    return AdminPage(
      toolbar: [
        const CourseSelector(),
        AdminSearchField(onChanged: (q) => setState(() => _query = q)),
        DropdownButton<String?>(
          value: _status,
          hint: Text(tr('admin.exams.allStatuses')),
          items: [
            DropdownMenuItem(value: null, child: Text(tr('admin.exams.allStatuses'))),
            for (final s in const ['pending', 'ongoing', 'finished'])
              DropdownMenuItem(value: s, child: Text(tr('admin.status.$s'))),
          ],
          onChanged: (v) => setState(() => _status = v),
        ),
        FilledButton.icon(
          key: const ValueKey('exam-add'),
          onPressed: _create,
          icon: const Icon(Icons.add),
          label: Text(tr('admin.exams.create')),
        ),
      ],
      body: AdminAsyncView<List<AdminExamModel>>(
        value: ref.watch(courseExamsProvider(courseId)),
        onRetry: () => ref.invalidate(courseExamsProvider(courseId)),
        data: (exams) {
          final visible = [
            for (final e in exams)
              if ((_status == null || e.status == _status) && matchesSearch(_query, [e.name, e.classe.summary])) e,
          ];
          if (visible.isEmpty) {
            return AdminEmptyState(
              message: tr(exams.isEmpty ? 'admin.exams.empty' : 'admin.common.noMatches'),
              icon: Icons.quiz_outlined,
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: visible.length,
            itemBuilder: (context, i) {
              final e = visible[i];
              return Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.quiz_outlined)),
                  title: Text(e.name),
                  subtitle: Text([
                    e.classe.summary,
                    tr('admin.exams.minutes', namedArgs: {'n': '${e.time}'}),
                    formatAdminDate(context, e.createdAt),
                    if (e.excludeFromAverage) tr('admin.exams.excluded'),
                  ].where((s) => s.isNotEmpty).join(' · ')),
                  trailing: StatusTag(status: e.status),
                  onTap: () => context.go('/admin/exams/${e.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
