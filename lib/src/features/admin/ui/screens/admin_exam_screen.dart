import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/logic/exam_status.dart';
import '../../domain/models/admin_exam_model.dart';
import '../../domain/models/admin_views_models.dart';
import '../../domain/models/exam_question_model.dart';
import '../view_models/admin_exams_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_feedback.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';
import '../widgets/exam_form_dialog.dart';
import '../widgets/question_form_dialog.dart';
import '../widgets/status_chips.dart';

/// Exam detail: lifecycle actions, question editor and results.
class AdminExamScreen extends ConsumerWidget {
  const AdminExamScreen({super.key, required this.examId});

  final String examId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AdminAsyncView<AdminExamModel>(
      value: ref.watch(adminExamProvider(examId)),
      onRetry: () => ref.invalidate(adminExamProvider(examId)),
      data: (exam) => DefaultTabController(
        length: 2,
        child: AdminPage(
          header: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ExamHeader(exam: exam),
              const SizedBox(height: 8),
              TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: [
                  Tab(key: const ValueKey('tab-questions'), text: tr('admin.questions.title')),
                  Tab(key: const ValueKey('tab-results'), text: tr('admin.results.title')),
                ],
              ),
            ],
          ),
          body: TabBarView(
            children: [
              _QuestionsTab(exam: exam),
              _ResultsTab(exam: exam),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExamHeader extends ConsumerWidget {
  const _ExamHeader({required this.exam});

  final AdminExamModel exam;

  Future<void> _advance(BuildContext context, WidgetRef ref) async {
    final next = ExamStatus.next(exam.status);
    if (next == null) return;
    if (next == ExamStatus.ongoing) {
      final count = ref.read(examQuestionsProvider(exam.id)).valueOrNull?.length ?? 0;
      final ok = await confirmAction(
        context,
        title: tr('admin.exams.open'),
        message: count == 0 ? tr('admin.exams.openNoQuestions') : tr('admin.exams.openConfirm'),
        confirmLabel: tr('admin.exams.open'),
        destructive: count == 0,
      );
      if (!ok) return;
    } else {
      final ok = await confirmAction(
        context,
        title: tr('admin.exams.close'),
        message: tr('admin.exams.closeConfirm'),
        confirmLabel: tr('admin.exams.close'),
        destructive: true,
      );
      if (!ok) return;
    }
    if (!context.mounted) return;
    final result = await ref.read(examsControllerProvider.notifier).changeStatus(exam, next);
    if (context.mounted) showResult(context, result, successKey: 'admin.exams.statusChanged');
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await confirmAction(
      context,
      title: tr('admin.exams.delete'),
      message: tr('admin.exams.deleteConfirm', namedArgs: {'name': exam.name}),
      confirmLabel: tr('admin.common.delete'),
      destructive: true,
    );
    if (!ok || !context.mounted) return;
    final result = await ref.read(examsControllerProvider.notifier).delete(exam);
    if (context.mounted && showResult(context, result, successKey: 'admin.common.deleted')) {
      context.go('/admin/exams');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final next = ExamStatus.next(exam.status);
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(child: Text(exam.name, style: text.titleLarge)),
                  const SizedBox(width: 12),
                  StatusTag(status: exam.status),
                ],
              ),
              Text([
                exam.classe.summary,
                tr('admin.exams.minutes', namedArgs: {'n': '${exam.time}'}),
                if (exam.excludeFromAverage) tr('admin.exams.excluded'),
              ].where((s) => s.isNotEmpty).join(' · ')),
              Text(tr('admin.exams.statusHint.${exam.status}'), style: text.bodySmall),
            ],
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (next != null)
              FilledButton.icon(
                key: const ValueKey('exam-advance'),
                onPressed: () => _advance(context, ref),
                icon: Icon(next == ExamStatus.ongoing ? Icons.play_arrow : Icons.stop),
                label: Text(tr(next == ExamStatus.ongoing ? 'admin.exams.open' : 'admin.exams.close')),
              ),
            OutlinedButton.icon(
              onPressed: () => showExamFormDialog(context, courseId: exam.courseId, exam: exam),
              icon: const Icon(Icons.edit_outlined),
              label: Text(tr('admin.common.edit')),
            ),
            IconButton(
              tooltip: tr('admin.exams.delete'),
              onPressed: () => _delete(context, ref),
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuestionsTab extends ConsumerWidget {
  const _QuestionsTab({required this.exam});

  final AdminExamModel exam;

  Future<void> _delete(BuildContext context, WidgetRef ref, ExamQuestionModel q) async {
    final ok = await confirmAction(
      context,
      title: tr('admin.questions.delete'),
      message: tr('admin.questions.deleteConfirm'),
      confirmLabel: tr('admin.common.delete'),
      destructive: true,
    );
    if (!ok || !context.mounted) return;
    final result = await ref.read(examQuestionsProvider(exam.id).notifier).delete(q.id);
    if (context.mounted) showResult(context, result, successKey: 'admin.common.deleted');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locked = exam.questionsLocked;
    return AdminAsyncView<List<ExamQuestionModel>>(
      value: ref.watch(examQuestionsProvider(exam.id)),
      onRetry: () => ref.invalidate(examQuestionsProvider(exam.id)),
      data: (questions) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: locked
                ? Row(
                    children: [
                      const Icon(Icons.lock_outline, size: 18),
                      const SizedBox(width: 8),
                      Expanded(child: Text(tr('admin.questions.locked'))),
                    ],
                  )
                : Wrap(
                    spacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      FilledButton.icon(
                        key: const ValueKey('question-add'),
                        onPressed: () => showQuestionFormDialog(context, examId: exam.id),
                        icon: const Icon(Icons.add),
                        label: Text(tr('admin.questions.create')),
                      ),
                      if (questions.length > 1)
                        Text(tr('admin.questions.reorderHint'), style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
          ),
          Expanded(
            child: questions.isEmpty
                ? AdminEmptyState(message: tr('admin.questions.empty'), icon: Icons.help_outline)
                : ReorderableListView.builder(
                    buildDefaultDragHandles: false,
                    padding: const EdgeInsets.all(16),
                    itemCount: questions.length,
                    onReorder: (oldIndex, newIndex) async {
                      // ReorderableListView reports the index before removal.
                      final target = newIndex > oldIndex ? newIndex - 1 : newIndex;
                      final result = await ref.read(examQuestionsProvider(exam.id).notifier).reorder(oldIndex, target);
                      if (context.mounted) showResult(context, result);
                    },
                    itemBuilder: (context, i) {
                      final q = questions[i];
                      return _QuestionCard(
                        key: ValueKey(q.id),
                        index: i,
                        question: q,
                        locked: locked,
                        onEdit: () => showQuestionFormDialog(context, examId: exam.id, question: q),
                        onDelete: () => _delete(context, ref, q),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    super.key,
    required this.index,
    required this.question,
    required this.locked,
    required this.onEdit,
    required this.onDelete,
  });

  final int index;
  final ExamQuestionModel question;
  final bool locked;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!locked)
              ReorderableDragStartListener(
                index: index,
                child: const Padding(padding: EdgeInsets.all(8), child: Icon(Icons.drag_indicator)),
              )
            else
              const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text('${question.order}. ${question.question}', style: text.titleMedium),
                  ),
                  const SizedBox(height: 8),
                  for (final a in question.answers)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor:
                                a.id == question.correctAnswerId ? colors.primary : colors.surfaceContainerHighest,
                            foregroundColor:
                                a.id == question.correctAnswerId ? colors.onPrimary : colors.onSurfaceVariant,
                            child: Text(a.line, style: const TextStyle(fontSize: 11)),
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(a.answer)),
                          if (a.id == question.correctAnswerId)
                            Icon(Icons.check_circle, size: 18, color: colors.primary),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            if (!locked) ...[
              IconButton(tooltip: tr('admin.common.edit'), onPressed: onEdit, icon: const Icon(Icons.edit_outlined)),
              IconButton(
                tooltip: tr('admin.common.delete'),
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ResultsTab extends ConsumerWidget {
  const _ResultsTab({required this.exam});

  final AdminExamModel exam;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AdminAsyncView<List<ExamResultModel>>(
      value: ref.watch(examResultsProvider(exam.id)),
      onRetry: () => ref.invalidate(examResultsProvider(exam.id)),
      data: (results) {
        if (results.isEmpty) return AdminEmptyState(message: tr('admin.results.empty'));
        final closed = results.where((r) => r.teste.isClosed).toList();
        final average =
            closed.isEmpty ? null : closed.map((r) => r.teste.score).reduce((a, b) => a + b) / closed.length;
        final submitted = results.where((r) => r.teste.status == 'finished').length;
        return RefreshIndicator(
          onRefresh: () => ref.refresh(examResultsProvider(exam.id).future),
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: results.length + 1,
            separatorBuilder: (_, i) => i == 0 ? const SizedBox(height: 8) : const Divider(height: 1),
            itemBuilder: (context, i) {
              if (i == 0) {
                return Row(
                  children: [
                    Expanded(
                      child: Text(tr('admin.results.summary', namedArgs: {
                        'submitted': '$submitted',
                        'total': '${results.length}',
                        'average': formatScore(average),
                      })),
                    ),
                    IconButton(
                      tooltip: tr('admin.common.refresh'),
                      onPressed: () => ref.invalidate(examResultsProvider(exam.id)),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                );
              }
              final r = results[i - 1];
              final t = r.teste;
              return ListTile(
                title: Text(r.studentName.isEmpty ? t.studentId : r.studentName),
                subtitle: Text([
                  if (t.questionCount > 0)
                    tr('admin.results.correctOf', namedArgs: {
                      'correct': '${t.correctCount}',
                      'total': '${t.questionCount}',
                    }),
                  if (t.finishedAt != null) formatAdminDateTime(context, t.finishedAt),
                ].join(' · ')),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (t.isClosed) Text(formatScore(t.score), style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(width: 8),
                    StatusTag(status: t.status),
                    Icon(Icons.chevron_right, color: t.status == 'finished' ? null : Colors.transparent),
                  ],
                ),
                onTap: t.status == 'finished' ? () => context.go('/admin/exams/${exam.id}/tests/${t.id}') : null,
              );
            },
          ),
        );
      },
    );
  }
}
