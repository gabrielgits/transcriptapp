import 'package:alertshow/alertshow.dart';
import 'package:bform/bform.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/utils/helpers.dart';

import '../../domain/models/teste_model.dart';
import '../widgets/icon_status_widget.dart';
import '../widgets/student_answers_review_widget.dart';

class TesteDetailPage extends StatelessWidget {
  final TesteModel teste;

  const TesteDetailPage({super.key, required this.teste});

  @override
  Widget build(BuildContext context) {
    const space = 10.0;
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('testeDetails.title')),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                teste.exam.name,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: space),
            _InfoRow(label: tr('testeDetails.subject'), value: teste.exam.classe.summary),
            const SizedBox(height: space),
            Row(
              children: [
                Text(
                  tr('testeDetails.status'),
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const Spacer(),
                Column(
                  children: [
                    IconStatusWidget(status: teste.status),
                    Text(
                      tr('status.${teste.status}'),
                      style: const TextStyle(fontSize: 8),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: space),
            if (teste.isClosed)
              _InfoRow(label: tr('testeDetails.score'), value: teste.score.toStringAsFixed(1)),
            const SizedBox(height: space),
            _InfoRow(
              label: tr('testeDetails.duration'),
              value: tr('testeDetails.minutes', namedArgs: {'minutes': '${teste.exam.time}'}),
            ),
            const BformDivider(),
            _InfoRow(
              label: tr('testeDetails.examDate'),
              value: dateHelper(date: teste.createdAt.toString()),
            ),
            const SizedBox(height: space),
            _InfoRow(
              label: tr('testeDetails.createDate'),
              value: dateHelper(date: teste.exam.createdAt.toString()),
            ),
            const BformDivider(),
            const SizedBox(height: 20),
            if (teste.isOpen && teste.exam.isOpen) _StartButton(teste: teste),
            if (teste.isOpen && !teste.exam.isOpen)
              ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(tr('testeDetails.notOpenYet')),
              ),
            if (teste.status == 'finished') ...[
              Text(
                tr('testeDetails.review'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: space),
              StudentAnswersReviewWidget(testeId: teste.id),
            ],
          ],
        ),
      ),
    );
  }
}

class _StartButton extends StatelessWidget {
  const _StartButton({required this.teste});

  final TesteModel teste;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: BformButton(
        colors: const [Colors.blueAccent, Colors.lightBlueAccent, Colors.lightBlue],
        fontSize: 20,
        style: BformButtonStyle.highlighted,
        onPressed: () async {
          final result = await alertshowDialog(
            title: tr('testeDetails.startExam'),
            content: Text(
              tr('testeDetails.warning', namedArgs: {'minutes': '${teste.exam.time}'}),
            ),
            noButton: tr('testeDetails.no'),
            yesButton: tr('testeDetails.yes'),
            context: context,
          );
          if (context.mounted && result) {
            context.pushNamed('testes-play', extra: {'testeId': teste.id});
          }
        },
        label: tr('testeDetails.start'),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(color: Colors.grey[700]),
          ),
        ),
      ],
    );
  }
}
