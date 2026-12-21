import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/testes/domain/models/question_model.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/form_widgets.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/teste_model.dart';
import '../../domain/models/teste_play_model.dart';
import '../view_models/testes_view_models.dart';

/// Plays a test: one question per page, a countdown based on `exam.time`,
/// and an automatic submission when the time runs out.
class TestePlayScreen extends ConsumerStatefulWidget {
  const TestePlayScreen({super.key, required this.testeId});

  final String testeId;

  @override
  ConsumerState<TestePlayScreen> createState() => _TestePlayScreenState();
}

class _TestePlayScreenState extends ConsumerState<TestePlayScreen> {
  final _pages = PageController();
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
    _pages.dispose();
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
    _pages.animateToPage(index, duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic);
  }

  Future<void> _confirmAndSubmit() async {
    final confirmed = await showConfirmDialog(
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
        showAppSnackbar(
          context: context,
          type: expired ? FeedbackType.warning : FeedbackType.success,
          message: expired
              ? tr('testePlay.expired')
              : tr('testePlay.success', namedArgs: {'score': value.score.toStringAsFixed(1)}),
        );
        context.goNamed('home');
      case Error<TesteModel>(:final error):
        showAppSnackbar(
          context: context,
          type: FeedbackType.danger,
          message: errorMessage(error),
        );
        // Allow a retry unless the server says the test is closed.
        setState(() => _sent = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(startTesteViewModelProvider(testeId: widget.testeId));
    return controller.when(
      loading: () => const AppScaffold(showBack: false, body: LoadingState()),
      error: (error, _) => _StartErrorView(message: errorMessage(error)),
      data: (play) => _buildPlay(context, play),
    );
  }

  Widget _buildPlay(BuildContext context, TestePlayModel play) {
    final questions = play.questions;
    final remaining = play.deadline.difference(DateTime.now());
    final sending = ref.watch(testesViewModelProvider).isLoading || _sent;
    final isLast = _current >= questions.length - 1;
    final answered = questions.where((q) => _selectedAnswers.containsKey(q.id)).length;

    return PopScope(
      canPop: false,
      child: AppScaffold(
        maxWidth: 720,
        topBar: AppTopBar(
          title: tr('testePlay.title'),
          showBack: false,
          leading: CircleIconButton(
            icon: Icons.close_rounded,
            tooltip: tr('testePlay.finish'),
            onPressed: sending ? null : _confirmAndSubmit,
          ),
          actions: [_Countdown(remaining: remaining)],
        ),
        bottomBar: questions.isEmpty
            ? null
            : BottomActionBar(
                child: Row(
                  children: [
                    if (_current > 0) ...[
                      AppButton(
                        label: tr('testePlay.back'),
                        icon: Icons.arrow_back_rounded,
                        variant: AppButtonVariant.secondary,
                        onPressed: sending ? null : () => _goTo(_current - 1),
                      ),
                      const SizedBox(width: AppSpacing.md),
                    ],
                    Expanded(
                      child: isLast
                          ? AppButton(
                              label: tr('testePlay.send'),
                              icon: Icons.send_rounded,
                              variant: AppButtonVariant.dark,
                              loading: sending,
                              onPressed: _confirmAndSubmit,
                            )
                          : AppButton(
                              label: tr('testePlay.next'),
                              icon: Icons.arrow_forward_rounded,
                              onPressed: sending ? null : () => _goTo(_current + 1),
                            ),
                    ),
                  ],
                ),
              ),
        body: questions.isEmpty
            ? EmptyState(message: tr('testePlay.noQuestions'), icon: Icons.quiz_outlined)
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.sm, AppSpacing.page, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Text(
                              tr('testePlay.questionOf', namedArgs: {
                                'current': '${_current + 1}',
                                'total': '${questions.length}',
                              }),
                              style: context.text.titleSmall,
                            ),
                            const Spacer(),
                            Text(
                              tr('testePlay.answered', namedArgs: {'count': '$answered', 'total': '${questions.length}'}),
                              style: context.text.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        AppProgressBar(
                          value: (_current + 1) / questions.length,
                          track: context.palette.cardMuted,
                          height: 8,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        SizedBox(
                          height: 40,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: questions.length,
                            separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
                            itemBuilder: (context, i) => _QuestionDot(
                              number: i + 1,
                              current: i == _current,
                              answered: _selectedAnswers.containsKey(questions[i].id),
                              onTap: () => _goTo(i),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pages,
                      itemCount: questions.length,
                      onPageChanged: (index) => setState(() => _current = index),
                      itemBuilder: (context, i) {
                        final question = questions[i];
                        return _QuestionView(
                          key: ValueKey(question.id),
                          number: i + 1,
                          question: question,
                          selectedAnswerId: _selectedAnswers[question.id],
                          onSelected: sending
                              ? null
                              : (answerId) => setState(() => _selectedAnswers[question.id] = answerId),
                        );
                      },
                    ),
                  ),
                ],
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
    return AppScaffold(
      title: tr('testePlay.title'),
      body: EmptyState(
        icon: Icons.lock_clock_rounded,
        tone: AppTone.yellow,
        message: message,
        action: AppButton(
          label: tr('noDataScreen.goHome'),
          variant: AppButtonVariant.secondary,
          onPressed: () => context.canPop() ? context.pop() : context.goNamed('home'),
        ),
      ),
    );
  }
}

class _Countdown extends StatelessWidget {
  const _Countdown({required this.remaining});

  final Duration remaining;

  @override
  Widget build(BuildContext context) {
    final safe = remaining.isNegative ? Duration.zero : remaining;
    final minutes = safe.inMinutes.toString().padLeft(2, '0');
    final seconds = (safe.inSeconds % 60).toString().padLeft(2, '0');
    final urgent = safe.inSeconds <= 60;
    final color = urgent ? context.palette.danger : context.palette.ink;
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.timer_outlined, size: 18, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            '$minutes:$seconds',
            semanticsLabel: tr('testePlay.timeLeft'),
            style: context.text.labelLarge!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuestionDot extends StatelessWidget {
  const _QuestionDot({required this.number, required this.current, required this.answered, required this.onTap});

  final int number;
  final bool current;
  final bool answered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bg = current ? p.ink : (answered ? AppColors.primary : p.card);
    final fg = current || answered ? Colors.white : p.muted;
    return Material(
      color: bg,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox.square(
          dimension: 40,
          child: Center(child: Text('$number', style: context.text.labelMedium!.copyWith(color: fg))),
        ),
      ),
    );
  }
}

class _QuestionView extends StatelessWidget {
  const _QuestionView({
    super.key,
    required this.number,
    required this.question,
    required this.selectedAnswerId,
    required this.onSelected,
  });

  final int number;
  final QuestionModel question;
  final String? selectedAnswerId;
  final ValueChanged<String>? onSelected;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.lg, AppSpacing.page, AppSpacing.xl),
      children: [
        HeroCard(
          label: tr('testePlay.question', namedArgs: {'number': '$number'}),
          value: Text(
            question.question,
            style: context.text.titleLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        for (final answer in question.answers) ...[
          _AnswerOption(
            line: answer.line,
            text: answer.answer,
            selected: answer.id == selectedAnswerId,
            onTap: onSelected == null ? null : () => onSelected!(answer.id),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}

class _AnswerOption extends StatelessWidget {
  const _AnswerOption({required this.line, required this.text, required this.selected, this.onTap});

  final String line;
  final String text;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: AppCard(
        onTap: onTap,
        padding: const EdgeInsets.all(14),
        border: Border.all(color: selected ? AppColors.primary : Colors.transparent, width: 2),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : p.cardMuted,
                shape: BoxShape.circle,
              ),
              child: Text(
                line.toUpperCase(),
                style: context.text.labelLarge!.copyWith(color: selected ? Colors.white : p.text, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(text, style: context.text.bodyLarge)),
            Icon(
              selected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
              color: selected ? AppColors.primary : p.outline,
            ),
          ],
        ),
      ),
    );
  }
}
