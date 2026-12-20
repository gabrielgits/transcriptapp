import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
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
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) {
        final denied = error is AppException && error.code == 'permission-denied';
        return _InfoMessage(
          icon: denied ? Icons.lock_clock : Icons.error_outline,
          text: denied ? tr('testeDetails.correctionLater') : errorMessage(error),
        );
      },
      data: (answers) {
        if (answers.isEmpty) {
          return _InfoMessage(icon: Icons.inbox, text: tr('testeDetails.noAnswers'));
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (index, answer) in answers.indexed)
              _AnswerTile(number: index + 1, answer: answer),
          ],
        );
      },
    );
  }
}

class _InfoMessage extends StatelessWidget {
  const _InfoMessage({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ListTile(leading: Icon(icon), title: Text(text));
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({required this.number, required this.answer});

  final int number;
  final StudentAnswerModel answer;

  static String _label(AnswerModel? a) =>
      a == null ? tr('testeDetails.noAnswer') : '${a.line} ) ${a.answer}';

  @override
  Widget build(BuildContext context) {
    final correct = answer.correctAnswer;
    return Card(
      child: ListTile(
        leading: Icon(
          answer.correct ? Icons.check_circle : Icons.cancel,
          color: answer.correct ? Colors.green : Colors.red,
        ),
        title: Text('$number. ${answer.question.question}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${tr('testeDetails.yourAnswer')}: ${_label(answer.answer)}'),
            if (!answer.correct && correct != null)
              Text(
                '${tr('testeDetails.correctAnswer')}: ${_label(correct)}',
                style: const TextStyle(color: Colors.green),
              ),
          ],
        ),
      ),
    );
  }
}
