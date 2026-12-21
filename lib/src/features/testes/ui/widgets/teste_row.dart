import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/helpers.dart';
import 'package:transcriptapp/src/utils/score.dart';

import '../../domain/models/teste_model.dart';

/// Test as a transaction-style row: status icon, exam name and date, score.
class TesteRow extends StatelessWidget {
  const TesteRow({super.key, required this.teste});

  final TesteModel teste;

  @override
  Widget build(BuildContext context) {
    final (tone, icon) = statusStyle(teste.status);
    final subject = teste.exam.classe.summary;
    return ListRowCard(
      leading: ToneIcon(icon: icon, tone: tone, size: 46),
      title: teste.exam.name.isEmpty ? tr('testes.title') : teste.exam.name,
      subtitle: [
        dateHelper(date: teste.createdAt.toString(), format: 'd MMM yyyy'),
        if (subject.isNotEmpty) subject,
      ].join(' • '),
      value: teste.isClosed ? teste.score.toStringAsFixed(1) : null,
      valueColor: teste.isClosed ? scoreColor(context, teste.score) : null,
      caption: teste.isClosed ? tr('status.${teste.status}') : null,
      trailing: teste.isClosed ? null : StatusPill(label: tr('status.${teste.status}'), tone: tone),
      onTap: () => context.pushNamed('testes-detail', extra: {'teste': teste}),
    );
  }
}
