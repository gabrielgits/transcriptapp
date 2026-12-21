import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/features/home/ui/widgets/student_page.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/settle.dart';

import '../../domain/models/teste_model.dart';
import '../view_models/testes_view_models.dart';
import '../widgets/teste_row.dart';

/// Tests tab: open / closed segments and the average of the closed tests.
class TestesListScreen extends ConsumerStatefulWidget {
  const TestesListScreen({super.key});

  @override
  ConsumerState<TestesListScreen> createState() => _TestesListScreenState();
}

class _TestesListScreenState extends ConsumerState<TestesListScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final testesAsync = ref.watch(getAllTestesViewModelProvider);
    final testes = testesAsync.valueOrNull ?? const <TesteModel>[];
    final open = [for (final t in testes) if (t.isOpen) t];
    final closed = [for (final t in testes) if (t.isClosed) t];
    final scored = [for (final t in closed) if (!t.excludeFromAverage) t];
    final average = scored.isEmpty ? 0.0 : scored.fold<double>(0, (s, t) => s + t.score) / scored.length;

    return StudentPage(
      title: tr('testes.title'),
      onRefresh: () async {
        ref.invalidate(getAllTestesViewModelProvider);
        await settle(ref.read(getAllTestesViewModelProvider.future));
      },
      children: [
        SegmentedTabs(
          labels: [
            '${tr('testes.open')} (${open.length})',
            '${tr('testes.closed')} (${closed.length})',
          ],
          selected: _tab,
          onChanged: (i) => setState(() => _tab = i),
        ),
        const SizedBox(height: AppSpacing.lg),
        HeroCard(
          label: tr('testes.average'),
          value: BigNumber(average, suffix: tr('home.outOf20')),
          caption: Text(tr('testes.averageCaption', namedArgs: {'count': '${scored.length}'})),
          trailing: const Icon(Icons.insights_rounded),
        ),
        SectionHeader(
          title: _tab == 0 ? tr('testes.openTitle') : tr('testes.closedTitle'),
          info: _tab == 0 ? tr('testes.openInfo') : null,
        ),
        AsyncStateView<List<TesteModel>>(
          value: testesAsync,
          errorMessage: errorMessage,
          onRetry: () => ref.invalidate(getAllTestesViewModelProvider),
          data: (_) {
            final list = _tab == 0 ? open : closed;
            if (list.isEmpty) {
              return EmptyState(
                message: tr(_tab == 0 ? 'testes.noOpen' : 'testes.noClosed'),
                icon: _tab == 0 ? Icons.event_available_rounded : Icons.assignment_outlined,
              );
            }
            return CardColumn(children: [for (final t in list) TesteRow(teste: t)]);
          },
        ),
      ],
    );
  }
}
