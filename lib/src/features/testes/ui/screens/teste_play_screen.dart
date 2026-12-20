import 'dart:async';

import 'package:alertshow/alertshow.dart';
import 'package:bform/bform.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/testes/domain/models/question_model.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/loading_widget.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/teste_model.dart';
import '../../domain/models/teste_play_model.dart';
import '../view_models/testes_view_models.dart';

/// Plays a test: one question per slide, a countdown based on `exam.time`,
/// and an automatic submission when the time runs out.
class TestePlayScreen extends ConsumerStatefulWidget {
  const TestePlayScreen({super.key, required this.testeId});

  final String testeId;

  @override
  ConsumerState<TestePlayScreen> createState() => _TestePlayScreenState();
}

class _TestePlayScreenState extends ConsumerState<TestePlayScreen> {
  final _carousel = CarouselSliderController();
  final Map<String, String> _selectedAnswers = {};
  int _current = 0;
  bool _sent = false;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _onTick() {
    if (!mounted) return;
    final play = ref.read(startTesteViewModelProvider(testeId: widget.testeId)).valueOrNull;
    if (play == null) return;
    if (!_sent && !DateTime.now().isBefore(play.deadline)) {
      _submit(auto: true);
    }
    setState(() {});
  }

  void _goTo(int index) {
    setState(() => _current = index);
    _carousel.animateToPage(index);
  }

  Future<void> _confirmAndSubmit() async {
    final confirmed = await alertshowDialog(
      title: tr('testePlay.send'),
      content: Text(tr('testePlay.warning')),
      noButton: tr('testePlay.no'),
      yesButton: tr('testePlay.yes'),
      context: context,
    );
    if (mounted && confirmed) await _submit();
  }

  Future<void> _submit({bool auto = false}) async {
    if (_sent) return;
    _sent = true;
    _ticker?.cancel();

    final result = await ref.read(testesViewModelProvider.notifier).sendStudentAnswers(
          selectedAnswers: Map.of(_selectedAnswers),
          testeId: widget.testeId,
        );
    if (!mounted) return;

    switch (result) {
      case Ok<TesteModel>(:final value):
        final expired = value.expired || value.status == 'missing';
        alertshowSnackbar(
          context: context,
          type: expired ? AlertshowType.warning : AlertshowType.success,
          message: expired
              ? tr('testePlay.expired')
              : tr('testePlay.success', namedArgs: {'score': value.score.toStringAsFixed(1)}),
        );
        context.goNamed('home');
      case Error<TesteModel>(:final error):
        alertshowSnackbar(
          context: context,
          type: AlertshowType.danger,
          message: errorMessage(error),
        );
        // Allow a retry unless the server says the test is closed.
        setState(() => _sent = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(startTesteViewModelProvider(testeId: widget.testeId));

    return SafeArea(
      child: controller.when(
        loading: () => const Scaffold(body: Center(child: LoadingWidget())),
        error: (error, _) => _StartErrorView(message: errorMessage(error)),
        data: (play) => _buildPlay(context, play),
      ),
    );
  }

  Widget _buildPlay(BuildContext context, TestePlayModel play) {
    final questions = play.questions;
    final remaining = play.deadline.difference(DateTime.now());
    final isSending = ref.watch(testesViewModelProvider).isLoading;

    return Scaffold(
      body: Column(
        children: [
          _TitleWidget(remaining: remaining),
          const SizedBox(height: 10),
          if (questions.isEmpty)
            Expanded(child: Center(child: Text(tr('testePlay.noQuestions'))))
          else
            Expanded(
              child: Column(
                children: [
                  CarouselSlider(
                    items: [
                      for (final question in questions)
                        _QuestionWidget(
                          key: ValueKey(question.id),
                          question: question,
                          selectedAnswerId: _selectedAnswers[question.id],
                          onSelected: (answerId) =>
                              setState(() => _selectedAnswers[question.id] = answerId),
                        ),
                    ],
                    carouselController: _carousel,
                    options: CarouselOptions(
                      height: 370.0,
                      autoPlay: false,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: false,
                      onPageChanged: (index, _) => setState(() => _current = index),
                    ),
                  ),
                  const Spacer(),
                  Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      for (var i = 0; i < questions.length; i++)
                        GestureDetector(
                          onTap: () => _goTo(i),
                          child: Container(
                            width: 12.0,
                            height: 12.0,
                            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: (_selectedAnswers.containsKey(questions[i].id)
                                      ? Theme.of(context).colorScheme.primary
                                      : (Theme.of(context).brightness == Brightness.dark
                                          ? Colors.white
                                          : Colors.black))
                                  .withValues(alpha: _current == i ? 0.9 : 0.4),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
      bottomNavigationBar: isSending || _sent
          ? const SizedBox(height: 60, child: Center(child: LoadingWidget()))
          : BformFooter(
              leftChild: _current < 1
                  ? null
                  : BformButton(
                      label: tr('testePlay.back'),
                      colors: [Theme.of(context).colorScheme.primary],
                      style: BformButtonStyle.outlined,
                      onPressed: () => _goTo(_current - 1),
                    ),
              middleChild: BformButton(
                label: tr('testePlay.finish'),
                colors: const [Colors.red],
                style: BformButtonStyle.outlined,
                onPressed: _confirmAndSubmit,
              ),
              rightChild: _current > questions.length - 2
                  ? null
                  : BformButton(
                      label: tr('testePlay.next'),
                      colors: [Theme.of(context).colorScheme.primary],
                      style: BformButtonStyle.outlined,
                      onPressed: () => _goTo(_current + 1),
                    ),
            ),
    );
  }
}

class _StartErrorView extends StatelessWidget {
  const _StartErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('testePlay.title'))),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_clock, size: 64),
              const SizedBox(height: 16),
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.canPop() ? context.pop() : context.goNamed('home'),
                child: Text(tr('noDataScreen.goHome')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TitleWidget extends StatelessWidget {
  const _TitleWidget({required this.remaining});

  final Duration remaining;

  @override
  Widget build(BuildContext context) {
    final safe = remaining.isNegative ? Duration.zero : remaining;
    final minutes = safe.inMinutes.toString().padLeft(2, '0');
    final seconds = (safe.inSeconds % 60).toString().padLeft(2, '0');
    final urgent = safe.inSeconds <= 60;

    return Container(
      height: 50,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: const BorderRadius.all(Radius.circular(20)),
      ),
      child: Row(
        children: [
          Text(tr('testePlay.title'), style: Theme.of(context).textTheme.titleMedium),
          const Spacer(),
          Icon(Icons.timer, color: urgent ? Colors.red : null),
          const SizedBox(width: 4),
          Text(
            '$minutes:$seconds',
            semanticsLabel: tr('testePlay.timeLeft'),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: urgent ? Colors.red : null,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
          ),
        ],
      ),
    );
  }
}

class _QuestionWidget extends StatelessWidget {
  const _QuestionWidget({
    super.key,
    required this.question,
    required this.selectedAnswerId,
    required this.onSelected,
  });

  final QuestionModel question;
  final String? selectedAnswerId;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 60),
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),
          child: Center(
            child: Text(
              question.question,
              style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 14),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Container(
          decoration: const BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          height: 250,
          child: RadioGroup<String>(
            groupValue: selectedAnswerId,
            onChanged: (value) {
              if (value != null) onSelected(value);
            },
            child: ListView.builder(
              itemCount: question.answers.length,
              itemBuilder: (context, index) {
                final answer = question.answers[index];
                return RadioListTile<String>(
                  value: answer.id,
                  title: Text('${answer.line} ) ${answer.answer}', style: const TextStyle(fontSize: 12)),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
