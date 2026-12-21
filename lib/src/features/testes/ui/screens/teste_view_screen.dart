import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/form_widgets.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/helpers.dart';
import 'package:transcriptapp/src/utils/score.dart';

import '../../domain/models/teste_model.dart';
import '../widgets/student_answers_review_widget.dart';

/// Test details: score hero, exam information, start button or correction.
class TesteDetailPage extends StatelessWidget {
  const TesteDetailPage({super.key, required this.teste});

  final TesteModel teste;

  @override
  Widget build(BuildContext context) {
    final (tone, icon) = statusStyle(teste.status);
    final canStart = teste.isOpen && teste.exam.isOpen;

    return AppScaffold(
      title: tr('testeDetails.title'),
      bottomBar: canStart ? BottomActionBar(child: _StartButton(teste: teste)) : null,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.sm, AppSpacing.page, AppSpacing.xxl),
        children: [
          HeroCard(
            style: teste.isClosed ? HeroStyle.brand : HeroStyle.dark,
            label: teste.exam.name,
            trailing: StatusPill(label: tr('status.${teste.status}'), tone: tone, icon: icon, solid: true),
            value: teste.isClosed
                ? BigNumber(teste.score, suffix: tr('home.outOf20'))
                : Text(
                    tr('testeDetails.minutes', namedArgs: {'minutes': '${teste.exam.time}'}),
                    style: context.text.displaySmall!.copyWith(color: Colors.white),
                  ),
            caption: Text(
              teste.isClosed
                  ? tr('testeDetails.correctCount', namedArgs: {
                      'correct': '${teste.correctCount}',
                      'total': '${teste.questionCount}',
                    })
                  : tr('testeDetails.duration'),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
            child: Column(
              children: [
                _InfoRow(icon: Icons.menu_book_rounded, label: tr('testeDetails.subject'), value: teste.exam.classe.summary),
                _InfoRow(
                  icon: Icons.timer_outlined,
                  label: tr('testeDetails.duration'),
                  value: tr('testeDetails.minutes', namedArgs: {'minutes': '${teste.exam.time}'}),
                ),
                _InfoRow(
                  icon: Icons.event_rounded,
                  label: tr('testeDetails.examDate'),
                  value: dateHelper(date: teste.createdAt.toString(), format: 'd MMM yyyy • HH:mm'),
                ),
                if (teste.finishedAt != null)
                  _InfoRow(
                    icon: Icons.flag_outlined,
                    label: tr('testeDetails.finishedAt'),
                    value: dateHelper(date: teste.finishedAt.toString(), format: 'd MMM yyyy • HH:mm'),
                    last: true,
                  ),
              ],
            ),
          ),
          if (teste.isOpen && !teste.exam.isOpen) ...[
            const SizedBox(height: AppSpacing.lg),
            WarningNotice(text: tr('testeDetails.notOpenYet'), type: FeedbackType.info),
          ],
          if (canStart) ...[
            const SizedBox(height: AppSpacing.lg),
            WarningNotice(text: tr('testeDetails.warning', namedArgs: {'minutes': '${teste.exam.time}'})),
          ],
          if (teste.status == 'finished') ...[
            SectionHeader(title: tr('testeDetails.review')),
            StudentAnswersReviewWidget(testeId: teste.id),
          ],
        ],
      ),
    );
  }
}

class _StartButton extends StatelessWidget {
  const _StartButton({required this.teste});

  final TesteModel teste;

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: tr('testeDetails.start'),
      icon: Icons.play_arrow_rounded,
      expand: true,
      onPressed: () async {
        final confirmed = await showConfirmDialog(
          context: context,
          title: tr('testeDetails.startExam'),
          content: Text(tr('testeDetails.warning', namedArgs: {'minutes': '${teste.exam.time}'})),
          noButton: tr('testeDetails.no'),
          yesButton: tr('testeDetails.yes'),
        );
        if (context.mounted && confirmed) {
          context.pushNamed('testes-play', extra: {'testeId': teste.id});
        }
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value, this.last = false});

  final IconData icon;
  final String label;
  final String value;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: last ? null : Border(bottom: BorderSide(color: context.palette.outline)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: context.palette.muted),
          const SizedBox(width: AppSpacing.md),
          Text(label, style: context.text.bodyMedium!.copyWith(color: context.palette.muted)),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(value.isEmpty ? '—' : value, textAlign: TextAlign.end, style: context.text.titleSmall),
          ),
        ],
      ),
    );
  }
}
