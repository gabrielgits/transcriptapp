// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_answer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentAnswerModelImpl _$$StudentAnswerModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StudentAnswerModelImpl(
      id: json['id'] as String? ?? '',
      studentId: json['studentId'] as String? ?? '',
      testeId: json['testeId'] as String? ?? '',
      answerId: json['answerId'] as String? ?? '',
      correct: json['correct'] as bool? ?? false,
      question: json['question'] == null
          ? const AnsweredQuestionModel()
          : AnsweredQuestionModel.fromJson(
              json['question'] as Map<String, dynamic>),
      answer: json['answer'] == null
          ? null
          : AnswerModel.fromJson(json['answer'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$StudentAnswerModelImplToJson(
        _$StudentAnswerModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentId': instance.studentId,
      'testeId': instance.testeId,
      'answerId': instance.answerId,
      'correct': instance.correct,
      'question': instance.question,
      'answer': instance.answer,
    };
