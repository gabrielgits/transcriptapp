import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/logic/question_draft.dart';

/// Localised message for errors raised in the admin area.
String adminErrorMessage(Object? error) {
  if (error is QuestionDraftException) return tr('admin.questions.errors.${error.error.name}');
  final code = error is AppException ? error.code : null;
  final key = switch (code) {
    'exam-locked' => 'admin.errors.examLocked',
    'invalid-transition' => 'admin.errors.invalidTransition',
    'already-exists' || 'email-already-in-use' => 'admin.errors.alreadyExists',
    'invalid-argument' => 'admin.errors.invalidData',
    'failed-precondition' => 'admin.errors.notAllowedNow',
    _ => null,
  };
  return key == null ? errorMessage(error) : tr(key);
}

void showAdminSnack(BuildContext context, String message, {bool error = false}) => showAppSnackbar(
      context: context,
      message: message,
      type: error ? FeedbackType.danger : FeedbackType.success,
    );

/// Shows [successKey] on success or the localised error; returns whether it succeeded.
bool showResult(BuildContext context, Result<Object?> result, {String? successKey}) {
  if (!context.mounted) return result is Ok;
  switch (result) {
    case Ok():
      if (successKey != null) showAdminSnack(context, tr(successKey));
      return true;
    case Error(:final error):
      showAdminSnack(context, adminErrorMessage(error), error: true);
      return false;
  }
}

/// Confirmation dialog; resolves to `true` when confirmed.
Future<bool> confirmAction(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
  bool destructive = false,
}) =>
    showConfirmDialog(
      context: context,
      title: title,
      content: Text(message),
      noButton: tr('admin.common.cancel'),
      yesButton: confirmLabel ?? tr('admin.common.confirm'),
      destructive: destructive,
    );
