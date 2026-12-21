import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/score.dart';
import 'package:transcriptapp/src/utils/settle.dart';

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
class AdminExamScreen extends ConsumerStatefulWidget {
  const AdminExamScreen({super.key, required this.examId});

  final String examId;

  @override
  ConsumerState<AdminExamScreen> createState() => _AdminExamScreenState();
}

class _AdminExamScreenState extends ConsumerState<AdminExamScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return AdminAsyncView<AdminExamModel>(
      value: ref.watch(adminExamProvider(widget.examId)),
      onRetry: () => ref.invalidate(adminExamProvider(widget.examId)),
      data: (exam) {
        final questions = ref.watch(examQuestionsProvider(exam.id)).valueOrNull?.length;
        final results = ref.watch(examResultsProvider(exam.id)).valueOrNull?.length;
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 960 + adminGutter(context) * 2),
            child: RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(examQuestionsProvider(exam.id));
                await settle(ref.refresh(examResultsProvider(exam.id).future));
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: adminListPadding(context, top: AppSpacing.lg),
                children: [
                  _ExamHero(exam: exam),
                  const SizedBox(height: AppSpacing.xl),
                  SegmentedTabs(
                    labels: [
                      '${tr('admin.questions.title')}${questions == null ? '' : ' ($questions)'}',
                      '${tr('admin.results.title')}${results == null ? '' : ' ($results)'}',
                    ],
                    selected: _tab,
                    onChanged: (i) => setState(() => _tab = i),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (_tab == 0) _QuestionsTab(exam: exam) else _ResultsTab(exam: exam),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ExamHero extends ConsumerStatefulWidget {
  const _ExamHero({required this.exam});

  final AdminExamModel exam;

  @override
  ConsumerState<_ExamHero> createState() => _ExamHeroState();
}

class _ExamHeroState extends ConsumerState<_ExamHero> {
  Future<void> _advance() async {
    final next = ExamStatus.next(widget.exam.status);
    if (next == null) return;
    if (next == ExamStatus.ongoing) {
      final count = ref.read(examQuestionsProvider(widget.exam.id)).valueOrNull?.length ?? 0;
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
    if (!mounted) return;
    final result = await ref.read(examsControllerProvider.notifier).changeStatus(widget.exam, next);
    if (mounted) showResult(context, result, successKey: 'admin.exams.statusChanged');
  }

  Future<void> _delete() async {
    final ok = await confirmAction(
      context,
      title: tr('admin.exams.delete'),
      message: tr('admin.exams.deleteConfirm', namedArgs: {'name': widget.exam.name}),
      confirmLabel: tr('admin.common.delete'),
      destructive: true,
    );
    if (!ok || !mounted) return;
    final result = await ref.read(examsControllerProvider.notifier).delete(widget.exam);
    if (mounted && showResult(context, result, successKey: 'admin.common.deleted')) {
      context.go('/admin/exams');
    }
  }

  @override
  Widget build(BuildContext context) {
    final exam = widget.exam;
    final next = ExamStatus.next(exam.status);
    final (tone, icon) = statusStyle(exam.status);
    return HeroCard(
      style: exam.status == 'ongoing' ? HeroStyle.brand : HeroStyle.dark,
      label: exam.classe.summary.isEmpty ? tr('admin.exams.exam') : exam.classe.summary,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          StatusPill(label: tr('admin.status.${exam.status}'), tone: tone, icon: icon, solid: true),
          const SizedBox(width: AppSpacing.sm),
          CircleIconButton(
            icon: Icons.delete_outline_rounded,
            size: 36,
            tooltip: tr('admin.exams.delete'),
            background: Colors.white.withValues(alpha: 0.15),
            foreground: Colors.white,
            onPressed: _delete,
          ),
        ],
      ),
      value: Text(exam.name, style: context.text.headlineMedium!.copyWith(color: Colors.white)),
      caption: Text([
        tr('admin.exams.minutes', namedArgs: {'n': '${exam.time}'}),
        if (exam.excludeFromAverage) tr('admin.exams.excluded'),
        tr('admin.exams.statusHint.${exam.status}'),
      ].join(' • ')),
      actions: [
        if (next != null)
          HeroButton(
            key: const ValueKey('exam-advance'),
            label: tr(next == ExamStatus.ongoing ? 'admin.exams.open' : 'admin.exams.close'),
            icon: next == ExamStatus.ongoing ? Icons.play_arrow_rounded : Icons.stop_rounded,
            onPressed: _advance,
          ),
        HeroButton(
          label: tr('admin.common.edit'),
          icon: Icons.edit_outlined,
          primary: next == null,
          onPressed: () => showExamFormDialog(context, courseId: exam.courseId, exam: exam),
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
          if (locked)
            WarningNotice(text: tr('admin.questions.locked'), type: FeedbackType.info)
          else
            Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                AdminAddButton(
                  key: const ValueKey('question-add'),
                  onPressed: () => showQuestionFormDialog(context, examId: exam.id),
                  label: tr('admin.questions.create'),
                ),
                if (questions.length > 1) Text(tr('admin.questions.reorderHint'), style: context.text.bodySmall),
              ],
            ),
          const SizedBox(height: AppSpacing.lg),
          if (questions.isEmpty)
            AdminEmptyState(message: tr('admin.questions.empty'), icon: Icons.help_outline_rounded)
          else
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: questions.length,
              proxyDecorator: (child, _, __) => Material(type: MaterialType.transparency, child: child),
              onReorder: (oldIndex, newIndex) async {
                // ReorderableListView reports the index before removal.
                final target = newIndex > oldIndex ? newIndex - 1 : newIndex;
                final result = await ref.read(examQuestionsProvider(exam.id).notifier).reorder(oldIndex, target);
                if (context.mounted) showResult(context, result);
              },
              itemBuilder: (context, i) {
                final q = questions[i];
                return Padding(
                  key: ValueKey(q.id),
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: _QuestionCard(
                    index: i,
                    question: q,
                    locked: locked,
                    onEdit: () => showQuestionFormDialog(context, examId: exam.id, question: q),
                    onDelete: () => _delete(context, ref, q),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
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
    final p = context.palette;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!locked)
                ReorderableDragStartListener(
                  index: index,
                  child: Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm, top: 6),
                    child: Icon(Icons.drag_indicator_rounded, color: p.muted),
                  ),
                ),
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: p.ink, shape: BoxShape.circle),
                child: Text('${question.order}', style: context.text.labelMedium!.copyWith(color: Colors.white)),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(question.question, style: context.text.titleSmall),
                ),
              ),
              if (!locked)
                AdminActionsMenu(
                  onSelected: (a) => a == 'edit' ? onEdit() : onDelete(),
                  items: [
                    ('edit', Icons.edit_outlined, tr('admin.common.edit'), false),
                    ('delete', Icons.delete_outline_rounded, tr('admin.common.delete'), true),
                  ],
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          for (final a in question.answers)
            Builder(builder: (context) {
              final correct = a.id == question.correctAnswerId;
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: correct ? p.success.withValues(alpha: 0.1) : p.cardMuted,
                  borderRadius: AppRadius.smAll,
                ),
                child: Row(
                  children: [
                    Text(
                      a.line.toUpperCase(),
                      style: context.text.labelLarge!.copyWith(color: correct ? p.success : p.muted, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: Text(a.answer, style: context.text.bodyMedium)),
                    if (correct) Icon(Icons.check_circle_rounded, size: 18, color: p.success),
                  ],
                ),
              );
            }),
        ],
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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StatRow(
              children: [
                StatTile(
                  icon: Icons.assignment_turned_in_rounded,
                  tone: AppTone.green,
                  label: tr('admin.results.submitted'),
                  value: '$submitted',
                  suffix: '/ ${results.length}',
                ),
                StatTile(
                  icon: Icons.insights_rounded,
                  tone: AppTone.blue,
                  label: tr('testes.average'),
                  value: formatScore(average),
                  suffix: average == null ? null : '/ 20',
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            ResponsiveCardGrid(
              minItemWidth: 420,
              children: [
                for (final r in results)
                  ListRowCard(
                    leading: AppAvatar(name: r.studentName, radius: 23),
                    title: r.studentName.isEmpty ? r.teste.studentId : r.studentName,
                    subtitle: [
                      if (r.teste.questionCount > 0)
                        tr('admin.results.correctOf', namedArgs: {
                          'correct': '${r.teste.correctCount}',
                          'total': '${r.teste.questionCount}',
                        }),
                      if (r.teste.finishedAt != null) formatAdminDateTime(context, r.teste.finishedAt),
                    ].join(' • '),
                    value: r.teste.isClosed ? formatScore(r.teste.score) : null,
                    valueColor: r.teste.isClosed ? scoreColor(context, r.teste.score) : null,
                    trailing: r.teste.isClosed && r.teste.status == 'finished' ? null : StatusTag(status: r.teste.status),
                    onTap: r.teste.status == 'finished'
                        ? () => context.go('/admin/exams/${exam.id}/tests/${r.teste.id}')
                        : null,
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
