// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentStatsModelImpl _$$StudentStatsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StudentStatsModelImpl(
      id: json['id'] as String? ?? '',
      studentId: json['studentId'] as String? ?? '',
      courseId: json['courseId'] as String? ?? '',
      testesAverage: (json['testesAverage'] as num?)?.toDouble() ?? 0,
      testesReportAverage:
          (json['testesReportAverage'] as num?)?.toDouble() ?? 0,
      attendancesPercent: (json['attendancesPercent'] as num?)?.toDouble() ?? 0,
      attendancesCountAll: (json['attendancesCountAll'] as num?)?.toInt() ?? 0,
      attendancesCountPresent:
          (json['attendancesCountPresent'] as num?)?.toInt() ?? 0,
      attendancesCountAbsent:
          (json['attendancesCountAbsent'] as num?)?.toInt() ?? 0,
      dailypointsAverage: (json['dailypointsAverage'] as num?)?.toDouble() ?? 0,
      dailypointsAverageFinal:
          (json['dailypointsAverageFinal'] as num?)?.toDouble() ?? 0,
      dailypointsCountAll: (json['dailypointsCountAll'] as num?)?.toInt() ?? 0,
      finalAverage: (json['finalAverage'] as num?)?.toDouble() ?? 0,
      updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$StudentStatsModelImplToJson(
        _$StudentStatsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'testesAverage': instance.testesAverage,
      'testesReportAverage': instance.testesReportAverage,
      'attendancesPercent': instance.attendancesPercent,
      'attendancesCountAll': instance.attendancesCountAll,
      'attendancesCountPresent': instance.attendancesCountPresent,
      'attendancesCountAbsent': instance.attendancesCountAbsent,
      'dailypointsAverage': instance.dailypointsAverage,
      'dailypointsAverageFinal': instance.dailypointsAverageFinal,
      'dailypointsCountAll': instance.dailypointsCountAll,
      'finalAverage': instance.finalAverage,
      'updatedAt':
          const NullableTimestampConverter().toJson(instance.updatedAt),
    };
