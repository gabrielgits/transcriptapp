import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:transcriptapp/src/features/admin/domain/logic/question_draft.dart';
import 'package:transcriptapp/src/features/admin/domain/models/exam_question_model.dart';

void main() {
  group('QuestionBuilder.build', () {
    test('assigns lines A.., generates ids and stores the answer key', () {
      final q = QuestionBuilder.build(
        id: 'q1',
        question: '  2 + 2?  ',
        order: 3,
        options: const [OptionDraft(text: '3'), OptionDraft(text: ' 4 '), OptionDraft(text: '5')],
        correctIndex: 1,
        random: Random(1),
      );
      expect(q.id, 'q1');
      expect(q.question, '2 + 2?');
      expect(q.order, 3);
      expect(q.answers.map((a) => a.line), ['A', 'B', 'C']);
      expect(q.answers.map((a) => a.answer), ['3', '4', '5']);
      expect(q.answers.map((a) => a.id).toSet(), hasLength(3));
      expect(q.answers.every((a) => RegExp(r'^[a-z0-9]{12}$').hasMatch(a.id)), isTrue);
      expect(q.correctAnswerId, q.answers[1].id);
      expect(q.correctLine, 'B');
      expect(q.correctIndex, 1);
    });

    test('keeps existing option ids and re-letters after removal / reorder', () {
      final q = QuestionBuilder.build(
        id: 'q1',
        question: 'Capital?',
        order: 1,
        options: const [OptionDraft(id: 'opt-c', text: 'Luanda'), OptionDraft(id: 'opt-a', text: 'Lisboa')],
        correctIndex: 0,
      );
      expect(q.answers.map((a) => (a.id, a.line)), [('opt-c', 'A'), ('opt-a', 'B')]);
      expect(q.correctAnswerId, 'opt-c');
      expect(q.correctLine, 'A');
    });

    test('regenerates duplicated option ids', () {
      final q = QuestionBuilder.build(
        id: '',
        question: 'Q',
        order: 1,
        options: const [OptionDraft(id: 'x', text: 'a'), OptionDraft(id: 'x', text: 'b')],
        correctIndex: 1,
      );
      expect(q.answers.first.id, 'x');
      expect(q.answers.last.id, isNot('x'));
      expect(q.correctAnswerId, q.answers.last.id);
    });

    test('toFirestore writes the documented shape', () {
      final q = QuestionBuilder.build(
        id: 'q1',
        question: 'Q',
        order: 2,
        options: const [OptionDraft(id: 'a', text: 'yes'), OptionDraft(id: 'b', text: 'no')],
        correctIndex: 1,
      );
      expect(q.toFirestore(), {
        'question': 'Q',
        'order': 2,
        'answers': [
          {'id': 'a', 'line': 'A', 'answer': 'yes'},
          {'id': 'b', 'line': 'B', 'answer': 'no'},
        ],
        'correctAnswerId': 'b',
        'correctLine': 'B',
      });
    });

    test('rejects invalid input', () {
      QuestionDraftError? check(String q, List<String> opts, int? correct) => QuestionBuilder.validate(
            question: q,
            options: [for (final o in opts) OptionDraft(text: o)],
            correctIndex: correct,
          );
      expect(check(' ', ['a', 'b'], 0), QuestionDraftError.emptyQuestion);
      expect(check('Q', ['a'], 0), QuestionDraftError.tooFewOptions);
      expect(check('Q', List.filled(7, 'x'), 0), QuestionDraftError.tooManyOptions);
      expect(check('Q', ['a', ' '], 0), QuestionDraftError.emptyOption);
      expect(check('Q', ['a', 'b'], null), QuestionDraftError.noCorrectAnswer);
      expect(check('Q', ['a', 'b'], 2), QuestionDraftError.noCorrectAnswer);
      expect(check('Q', List.filled(6, 'x'), 5), isNull);
      expect(
        () => QuestionBuilder.build(id: '', question: 'Q', order: 1, options: const [], correctIndex: 0),
        throwsA(isA<QuestionDraftException>()),
      );
    });
  });

  group('ordering', () {
    ExamQuestionModel q(String id, int order) => ExamQuestionModel(id: id, order: order);

    test('nextOrder is max + 1', () {
      expect(QuestionBuilder.nextOrder(const []), 1);
      expect(QuestionBuilder.nextOrder([q('a', 1), q('b', 7), q('c', 3)]), 8);
    });

    test('reorder renumbers 1..n and returns only changed questions', () {
      final list = [q('a', 1), q('b', 2), q('c', 3), q('d', 4)];
      final changed = QuestionBuilder.reorder(list, 3, 1); // d moves to 2nd place
      expect({for (final c in changed) c.id: c.order}, {'d': 2, 'b': 3, 'c': 4});
    });

    test('reorder fixes gaps in the existing numbering', () {
      final changed = QuestionBuilder.reorder([q('a', 5), q('b', 9)], 0, 0);
      expect({for (final c in changed) c.id: c.order}, {'a': 1, 'b': 2});
    });
  });

  test('lineFor maps indexes to letters', () {
    expect([for (var i = 0; i < 6; i++) QuestionBuilder.lineFor(i)].join(), 'ABCDEF');
  });
}
