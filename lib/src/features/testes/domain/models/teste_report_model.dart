import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';

part 'teste_report_model.freezed.dart';

/// Last closed tests + `stats.testesReportAverage`.
@freezed
class TesteReportModel with _$TesteReportModel {
  const factory TesteReportModel({
    @Default(0) double average,
    @Default(<TesteModel>[]) List<TesteModel> testes,
  }) = _TesteReportModel;

  factory TesteReportModel.init() => const TesteReportModel();
}
