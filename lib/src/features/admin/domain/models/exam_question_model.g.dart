// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnswerOptionModelImpl _$$AnswerOptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AnswerOptionModelImpl(
      id: json['id'] as String? ?? '',
      line: json['line'] as String? ?? '',
      answer: json['answer'] as String? ?? '',
    );

Map<String, dynamic> _$$AnswerOptionModelImplToJson(
        _$AnswerOptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'line': instance.line,
      'answer': instance.answer,
    };

_$ExamQuestionModelImpl _$$ExamQuestionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ExamQuestionModelImpl(
      id: json['id'] as String? ?? '',
      question: json['question'] as String? ?? '',
      order: (json['order'] as num?)?.toInt() ?? 0,
      answers: (json['answers'] as List<dynamic>?)
              ?.map(
                  (e) => AnswerOptionModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AnswerOptionModel>[],
      correctAnswerId: json['correctAnswerId'] as String? ?? '',
      correctLine: json['correctLine'] as String? ?? '',
    );

Map<String, dynamic> _$$ExamQuestionModelImplToJson(
        _$ExamQuestionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'order': instance.order,
      'answers': instance.answers,
      'correctAnswerId': instance.correctAnswerId,
      'correctLine': instance.correctLine,
    };
