import 'package:flutter/material.dart';

import '../design/app_colors.dart';
import '../design/app_theme.dart';

/// Kind of user feedback, which drives its colour and icon.
enum FeedbackType {
  success(AppColors.success, Icons.check_circle_rounded),
  danger(AppColors.danger, Icons.error_rounded),
  warning(AppColors.warning, Icons.warning_rounded),
  info(AppColors.primary, Icons.info_rounded);

  const FeedbackType(this.color, this.icon);
  final Color color;
  final IconData icon;
}

/// Shows a floating snackbar with a coloured icon.
void showAppSnackbar({
  required BuildContext context,
  required String message,
  FeedbackType type = FeedbackType.success,
}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        width: MediaQuery.sizeOf(context).width > 640 ? 480 : null,
        content: Row(
          children: [
            Icon(type.icon, color: type.color),
            const SizedBox(width: 12),
            Expanded(child: Text(message, style: const TextStyle(color: Colors.white))),
          ],
        ),
      ),
    );
}

/// Shows a yes/no dialog. Resolves to `true` only when the user confirms.
Future<bool> showConfirmDialog({
  required BuildContext context,
  String? title,
  required Widget content,
  required String yesButton,
  String? noButton,
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: title == null ? null : Text(title),
      content: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420), child: content),
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      actions: [
        if (noButton != null)
          TextButton(
            style: TextButton.styleFrom(foregroundColor: context.palette.muted),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(noButton),
          ),
        FilledButton(
          style: destructive ? FilledButton.styleFrom(backgroundColor: context.palette.danger) : null,
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(yesButton),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Inline notice block (warning by default).
class WarningNotice extends StatelessWidget {
  const WarningNotice({super.key, required this.text, this.type = FeedbackType.warning});
  final String text;
  final FeedbackType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: type.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(type.icon, color: type.color),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: context.text.bodyMedium)),
        ],
      ),
    );
  }
}

