import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/logic/question_draft.dart';
import '../../domain/models/exam_question_model.dart';
import '../view_models/admin_exams_view_model.dart';
import 'admin_feedback.dart';

/// Question editor: text, order, 2–6 options (lines A, B, C… assigned
/// automatically) and the correct option.
Future<void> showQuestionFormDialog(BuildContext context, {required String examId, ExamQuestionModel? question}) {
  return showDialog<void>(
    context: context,
    builder: (_) => _QuestionFormDialog(examId: examId, question: question),
  );
}

class _OptionInput {
  _OptionInput({this.id, String text = ''}) : controller = TextEditingController(text: text);
  final String? id;
  final TextEditingController controller;
}

class _QuestionFormDialog extends ConsumerStatefulWidget {
  const _QuestionFormDialog({required this.examId, this.question});

  final String examId;
  final ExamQuestionModel? question;

  @override
  ConsumerState<_QuestionFormDialog> createState() => _QuestionFormDialogState();
}

class _QuestionFormDialogState extends ConsumerState<_QuestionFormDialog> {
  late final _text = TextEditingController(text: widget.question?.question);
  late final _order = TextEditingController(
    text: '${widget.question?.order ?? ref.read(examQuestionsProvider(widget.examId).notifier).nextOrder()}',
  );
  late final List<_OptionInput> _options = widget.question == null
      ? [for (var i = 0; i < 4; i++) _OptionInput()]
      : [for (final a in widget.question!.answers) _OptionInput(id: a.id, text: a.answer)];
  late int? _correct =
      widget.question == null || widget.question!.correctIndex < 0 ? null : widget.question!.correctIndex;
  QuestionDraftError? _error;
  bool _saving = false;

  @override
  void dispose() {
    _text.dispose();
    _order.dispose();
    for (final o in _options) {
      o.controller.dispose();
    }
    super.dispose();
  }

  void _addOption() {
    if (_options.length >= QuestionBuilder.maxOptions) return;
    setState(() => _options.add(_OptionInput()));
  }

  void _removeOption(int index) {
    if (_options.length <= QuestionBuilder.minOptions) return;
    setState(() {
      _options.removeAt(index).controller.dispose();
      if (_correct == index) {
        _correct = null;
      } else if (_correct != null && _correct! > index) {
        _correct = _correct! - 1;
      }
    });
  }

  Future<void> _submit() async {
    final drafts = [for (final o in _options) OptionDraft(id: o.id, text: o.controller.text)];
    final error = QuestionBuilder.validate(question: _text.text, options: drafts, correctIndex: _correct);
    setState(() => _error = error);
    if (error != null) return;
    final question = QuestionBuilder.build(
      id: widget.question?.id ?? '',
      question: _text.text,
      order: int.tryParse(_order.text) ?? 1,
      options: drafts,
      correctIndex: _correct,
    );
    setState(() => _saving = true);
    final result = await ref.read(examQuestionsProvider(widget.examId).notifier).save(question);
    if (!mounted) return;
    setState(() => _saving = false);
    if (showResult(context, result, successKey: 'admin.common.saved')) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(tr(widget.question == null ? 'admin.questions.create' : 'admin.questions.edit')),
      content: SizedBox(
        width: 600,
        child: SingleChildScrollView(
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      key: const ValueKey('question-text'),
                      controller: _text,
                      autofocus: true,
                      minLines: 2,
                      maxLines: 5,
                      decoration: InputDecoration(labelText: tr('admin.questions.question')),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 90,
                    child: TextField(
                      controller: _order,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: tr('admin.questions.order')),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(tr('admin.questions.optionsHint'), style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 8),
              RadioGroup<int>(
                groupValue: _correct,
                onChanged: (v) => setState(() => _correct = v),
                child: Column(
                  children: [
                    for (var i = 0; i < _options.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Radio<int>(key: ValueKey('question-correct-$i'), value: i),
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: _correct == i ? colors.primary : colors.surfaceContainerHighest,
                              foregroundColor: _correct == i ? colors.onPrimary : colors.onSurfaceVariant,
                              child: Text(QuestionBuilder.lineFor(i), style: const TextStyle(fontSize: 12)),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                key: ValueKey('question-option-$i'),
                                controller: _options[i].controller,
                                decoration: InputDecoration(
                                  isDense: true,
                                  hintText:
                                      tr('admin.questions.option', namedArgs: {'line': QuestionBuilder.lineFor(i)}),
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: tr('admin.questions.removeOption'),
                              onPressed: _options.length > QuestionBuilder.minOptions ? () => _removeOption(i) : null,
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _options.length < QuestionBuilder.maxOptions ? _addOption : null,
                  icon: const Icon(Icons.add),
                  label: Text(tr('admin.questions.addOption')),
                ),
              ),
              if (_error != null)
                Text(tr('admin.questions.errors.${_error!.name}'), style: TextStyle(color: colors.error)),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: Text(tr('admin.common.cancel')),
        ),
        FilledButton(
          key: const ValueKey('question-save'),
          onPressed: _saving ? null : _submit,
          child: _saving
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(tr('admin.common.save')),
        ),
      ],
    );
  }
}
