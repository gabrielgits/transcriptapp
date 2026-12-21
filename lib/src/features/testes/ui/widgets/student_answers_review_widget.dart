import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';

import '../../domain/models/answer_model.dart';
import '../../domain/models/student_answer_model.dart';
import '../view_models/testes_view_models.dart';

/// Correction of a closed test. The answer key is only readable once the
/// exam is finished; before that Firestore answers `permission-denied`.
class StudentAnswersReviewWidget extends ConsumerWidget {
  const StudentAnswersReviewWidget({super.key, required this.testeId});

  final String testeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(studentAnswersViewModelProvider(testeId: testeId));
    return controller.when(
      loading: () => const LoadingState(),
      error: (error, _) {
        final denied = error is AppException && error.code == 'permission-denied';
        return AppCard(
          child: EmptyState(
            icon: denied ? Icons.lock_clock_rounded : Icons.error_outline_rounded,
            tone: denied ? AppTone.blue : AppTone.red,
            message: denied ? tr('testeDetails.correctionLater') : errorMessage(error),
          ),
        );
      },
      data: (answers) {
        if (answers.isEmpty) {
          return AppCard(child: EmptyState(icon: Icons.inbox_rounded, message: tr('testeDetails.noAnswers')));
        }
        return CardColumn(
          children: [
            for (final (index, answer) in answers.indexed) AnswerReviewCard(number: index + 1, answer: answer),
          ],
        );
      },
    );
  }
}

/// One corrected question: the student's answer and, when wrong, the right one.
class AnswerReviewCard extends StatelessWidget {
  const AnswerReviewCard({super.key, required this.number, required this.answer});

  final int number;
  final StudentAnswerModel answer;

  static String _label(AnswerModel? a) => a == null ? tr('testeDetails.noAnswer') : '${a.line}) ${a.answer}';

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final correct = answer.correctAnswer;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              Expanded(child: Text('$number. ${answer.question.question}', style: context.text.titleSmall)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _AnswerLine(
            label: tr('testeDetails.yourAnswer'),
            text: _label(answer.answer),
            color: answer.correct ? p.success : p.danger,
          ),
          if (!answer.correct && correct != null) ...[
            const SizedBox(height: AppSpacing.sm),
            _AnswerLine(label: tr('testeDetails.correctAnswer'), text: _label(correct), color: p.success),
          ],
        ],
      ),
    );
  }
}

class _AnswerLine extends StatelessWidget {
  const _AnswerLine({required this.label, required this.text, required this.color});

  final String label;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: AppRadius.smAll),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '$label: ', style: context.text.labelMedium!.copyWith(color: color)),
            TextSpan(text: text, style: context.text.bodyMedium),
          ],
        ),
      ),
    );
  }
}
