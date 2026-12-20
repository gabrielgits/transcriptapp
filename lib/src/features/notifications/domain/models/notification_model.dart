import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
class NotificationModel with _$NotificationModel {
  const NotificationModel._();

  const factory NotificationModel({
    @Default('') String id,
    @Default('') String studentId,
    @TimestampConverter() required DateTime date,
    @Default('') String title,
    @Default('') String text,
    /// 'new' | 'read'
    @Default('new') String state,
    @Default('') String type,
  }) = _NotificationModel;

  bool get isNew => state == 'new';

  factory NotificationModel.init() => NotificationModel(date: DateTime.now());

  factory NotificationModel.fromJson(Map<String, Object?> json) =>
      _$NotificationModelFromJson(json);
}
