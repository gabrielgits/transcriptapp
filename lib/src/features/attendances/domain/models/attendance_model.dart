import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:transcriptapp/src/shared/models/classe_model.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

part 'attendance_model.freezed.dart';
part 'attendance_model.g.dart';

@freezed
class AttendanceModel with _$AttendanceModel {
  const factory AttendanceModel({
    @Default('') String id,
    /// 'pending' | 'present' | 'absent'
    @Default('pending') String status,
    @Default('') String studentId,
    @Default('') String courseId,
    @Default('') String classeId,
    @Default(ClasseModel()) ClasseModel classe,
    @TimestampConverter() required DateTime createdAt,
  }) = _AttendanceModel;

  factory AttendanceModel.init() => AttendanceModel(createdAt: DateTime.now());

  factory AttendanceModel.fromJson(Map<String, Object?> json) =>
      _$AttendanceModelFromJson(json);
}
