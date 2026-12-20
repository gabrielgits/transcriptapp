import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'config_model.freezed.dart';
part 'config_model.g.dart';

/// Local app settings. `id > 0` means the landing screen was already seen.
/// The session itself is owned by Firebase Auth.
@freezed
class ConfigModel with _$ConfigModel {
  const factory ConfigModel({
    @Default(0) int id,
    @Default('') String language,
  }) = _ConfigModel;

  factory ConfigModel.init() => const ConfigModel();

  factory ConfigModel.fromJson(Map<String, Object?> json) =>
      _$ConfigModelFromJson(json);
}
