import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/features/testes/domain/models/student_answer_model.dart';

import '../view_models/admin_exams_view_model.dart';
import '../widgets/admin_async_view.dart';
import '../widgets/admin_formatters.dart';
import '../widgets/admin_page.dart';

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
    final text = Theme.of(context).textTheme;
    return AdminPage(
      maxWidth: 900,
      header: result == null
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(result.studentName, style: text.titleLarge),
                Text([
                  result.teste.exam.name,
                  tr('admin.results.scoreValue', namedArgs: {'score': formatScore(result.teste.score)}),
                  tr('admin.results.correctOf', namedArgs: {
                    'correct': '${result.teste.correctCount}',
                    'total': '${result.teste.questionCount}',
                  }),
                ].join(' · ')),
              ],
            ),
      body: AdminAsyncView<List<StudentAnswerModel>>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        data: (answers) => answers.isEmpty
            ? AdminEmptyState(message: tr('admin.results.noAnswers'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: answers.length,
                itemBuilder: (context, i) => _AnswerCard(index: i, answer: answers[i]),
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
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final chosenId = answer.answer?.id ?? answer.answerId;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  answer.correct ? Icons.check_circle : Icons.cancel,
                  color: answer.correct ? Colors.green : colors.error,
                ),
                const SizedBox(width: 8),
                Expanded(child: Text('${index + 1}. ${answer.question.question}', style: text.titleMedium)),
              ],
            ),
            const SizedBox(height: 8),
            for (final option in answer.question.answers)
              Padding(
                padding: const EdgeInsets.only(bottom: 4, left: 32),
                child: Row(
                  children: [
                    Text('${option.line})  ', style: text.labelLarge),
                    Expanded(child: Text(option.answer)),
                    if (option.id == answer.question.correctAnswerId)
                      Tooltip(
                        message: tr('admin.results.correctAnswer'),
                        child: const Icon(Icons.check, color: Colors.green, size: 18),
                      ),
                    if (option.id == chosenId)
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(tr('admin.results.chosen')),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
