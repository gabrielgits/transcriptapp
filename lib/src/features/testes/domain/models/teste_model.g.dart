// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teste_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TesteModelImpl _$$TesteModelImplFromJson(Map<String, dynamic> json) =>
    _$TesteModelImpl(
      id: json['id'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      score: (json['score'] as num?)?.toDouble() ?? 0,
      points: (json['points'] as num?)?.toDouble() ?? 0,
      examId: json['examId'] as String? ?? '',
      courseId: json['courseId'] as String? ?? '',
      exam: ExamModel.fromJson(json['exam'] as Map<String, dynamic>),
      excludeFromAverage: json['excludeFromAverage'] as bool? ?? false,
      studentId: json['studentId'] as String? ?? '',
      correctCount: (json['correctCount'] as num?)?.toInt() ?? 0,
      questionCount: (json['questionCount'] as num?)?.toInt() ?? 0,
      expired: json['expired'] as bool? ?? false,
      startedAt: const NullableTimestampConverter().fromJson(json['startedAt']),
      finishedAt:
          const NullableTimestampConverter().fromJson(json['finishedAt']),
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
    );

Map<String, dynamic> _$$TesteModelImplToJson(_$TesteModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'score': instance.score,
      'points': instance.points,
      'examId': instance.examId,
      'courseId': instance.courseId,
      'exam': instance.exam,
      'excludeFromAverage': instance.excludeFromAverage,
      'studentId': instance.studentId,
      'correctCount': instance.correctCount,
      'questionCount': instance.questionCount,
      'expired': instance.expired,
      'startedAt':
          const NullableTimestampConverter().toJson(instance.startedAt),
      'finishedAt':
          const NullableTimestampConverter().toJson(instance.finishedAt),
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };
