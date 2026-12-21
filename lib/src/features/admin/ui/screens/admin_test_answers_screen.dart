import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/features/testes/domain/models/student_answer_model.dart';

import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import '../view_models/admin_exams_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_page.dart';
import '../widgets/status_chips.dart';

/// One student's submitted answers with the answer key.
class AdminTestAnswersScreen extends ConsumerWidget {
  const AdminTestAnswersScreen({super.key, required this.examId, required this.testId});

  final String examId;
  final String testId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(examResultsProvider(examId)).valueOrNull;
    final result = results?.where((r) => r.teste.id == testId).firstOrNull;
    final provider = testAnswersProvider(examId: examId, testId: testId);
    final score = result?.teste.score;
    return AdminAsyncView<List<StudentAnswerModel>>(
      value: ref.watch(provider),
      onRetry: () => ref.invalidate(provider),
      data: (answers) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 900 + adminGutter(context) * 2),
          child: ListView(
            padding: adminListPadding(context, top: AppSpacing.lg),
            children: [
              if (result != null) ...[
                HeroCard(
                  header: Container(
                    padding: const EdgeInsets.fromLTRB(10, 8, 12, 8),
                    decoration: BoxDecoration(color: context.palette.card, borderRadius: AppRadius.lgAll),
                    child: Row(
                      children: [
                        AppAvatar(name: result.studentName, radius: 22),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(result.studentName, style: context.text.titleSmall, overflow: TextOverflow.ellipsis),
                        ),
                        StatusTag(status: result.teste.status),
                      ],
                    ),
                  ),
                  label: result.teste.exam.name,
                  value: BigNumber(score ?? 0, suffix: tr('home.outOf20')),
                  caption: Text(tr('admin.results.correctOf', namedArgs: {
                    'correct': '${result.teste.correctCount}',
                    'total': '${result.teste.questionCount}',
                  })),
                ),
                const SizedBox(height: AppSpacing.xl),
              ],
              if (answers.isEmpty)
                AdminEmptyState(message: tr('admin.results.noAnswers'))
              else
                CardColumn(children: [for (final (i, a) in answers.indexed) _AnswerCard(index: i, answer: a)]),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({required this.index, required this.answer});

  final int index;
  final StudentAnswerModel answer;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final chosenId = answer.answer?.id ?? answer.answerId;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ToneIcon(
                icon: answer.correct ? Icons.check_rounded : Icons.close_rounded,
                tone: answer.correct ? AppTone.green : AppTone.red,
                size: 34,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('${index + 1}. ${answer.question.question}', style: context.text.titleSmall),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          for (final option in answer.question.answers)
            Builder(builder: (context) {
              final correct = option.id == answer.question.correctAnswerId;
              final chosen = option.id == chosenId;
              final color = correct ? p.success : (chosen ? p.danger : null);
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: color?.withValues(alpha: 0.1) ?? p.cardMuted,
                  borderRadius: AppRadius.smAll,
                  border: chosen ? Border.all(color: color ?? p.outline, width: 1.4) : null,
                ),
                child: Row(
                  children: [
                    Text(
                      option.line.toUpperCase(),
                      style: context.text.labelLarge!.copyWith(color: color ?? p.muted, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: Text(option.answer, style: context.text.bodyMedium)),
                    if (chosen) StatusPill(label: tr('admin.results.chosen'), tone: correct ? AppTone.green : AppTone.red),
                    if (correct && !chosen)
                      Tooltip(
                        message: tr('admin.results.correctAnswer'),
                        child: Icon(Icons.check_circle_rounded, color: p.success, size: 18),
                      ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}
