// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answered_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnsweredQuestionModelImpl _$$AnsweredQuestionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AnsweredQuestionModelImpl(
      id: json['id'] as String? ?? '',
      question: json['question'] as String? ?? '',
      examId: json['examId'] as String? ?? '',
      answers: (json['answers'] as List<dynamic>?)
              ?.map((e) => AnswerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AnswerModel>[],
      correctAnswerId: json['correctAnswerId'] as String?,
      correctLine: json['correctLine'] as String?,
    );

Map<String, dynamic> _$$AnsweredQuestionModelImplToJson(
        _$AnsweredQuestionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'examId': instance.examId,
      'answers': instance.answers,
      'correctAnswerId': instance.correctAnswerId,
      'correctLine': instance.correctLine,
    };
