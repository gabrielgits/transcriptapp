import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

/// Locale-aware date (`dd/MM/yyyy` style) for admin lists.
String formatAdminDate(BuildContext context, DateTime? date) {
  if (date == null || date.millisecondsSinceEpoch == 0) return '—';
  return DateFormat.yMd(context.locale.toString()).format(date.toLocal());
}

String formatAdminDateTime(BuildContext context, DateTime? date) {
  if (date == null || date.millisecondsSinceEpoch == 0) return '—';
  return DateFormat.yMd(context.locale.toString()).add_Hm().format(date.toLocal());
}

/// Score with one decimal (`12.5`), or `—`.
String formatScore(num? value) => value == null ? '—' : value.toStringAsFixed(1);
