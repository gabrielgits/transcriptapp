import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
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

void showAdminSnack(BuildContext context, String message, {bool error = false}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  final colors = Theme.of(context).colorScheme;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(message, style: error ? TextStyle(color: colors.onErrorContainer) : null),
      backgroundColor: error ? colors.errorContainer : null,
      behavior: SnackBarBehavior.floating,
      width: MediaQuery.sizeOf(context).width > 640 ? 480 : null,
    ));
}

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
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) {
      final colors = Theme.of(context).colorScheme;
      return AlertDialog(
        title: Text(title),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Text(message),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(tr('admin.common.cancel')),
          ),
          FilledButton(
            style: destructive
                ? FilledButton.styleFrom(backgroundColor: colors.error, foregroundColor: colors.onError)
                : null,
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmLabel ?? tr('admin.common.confirm')),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}
