import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../design/app_colors.dart';
import '../../design/app_spacing.dart';
import '../../design/app_theme.dart';
import 'tone_icon.dart';

/// Centred loading indicator.
class LoadingState extends StatelessWidget {
  const LoadingState({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(compact ? AppSpacing.md : 40),
        child: SizedBox.square(
          dimension: compact ? 22 : 32,
          child: const CircularProgressIndicator(strokeWidth: 3, strokeCap: StrokeCap.round),
        ),
      ),
    );
  }
}

/// Illustration-less empty state: pastel icon, message, optional action.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.message, this.title, this.icon = Icons.inbox_rounded, this.action, this.tone = AppTone.blue});

  final String? title;
  final String message;
  final IconData icon;
  final Widget? action;
  final AppTone tone;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ToneIcon(icon: icon, tone: tone, size: 72),
            const SizedBox(height: AppSpacing.lg),
            if (title != null) ...[
              Text(title!, style: context.text.titleMedium, textAlign: TextAlign.center),
              const SizedBox(height: 4),
            ],
            Text(message, textAlign: TextAlign.center, style: context.text.bodyMedium!.copyWith(color: context.palette.muted)),
            if (action != null) ...[const SizedBox(height: AppSpacing.lg), action!],
          ],
        ),
      ),
    );
  }
}

/// Error state with a retry button.
class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.message, this.onRetry, this.title});

  final String? title;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: title,
      message: message,
      icon: Icons.error_outline_rounded,
      tone: AppTone.red,
      action: onRetry == null
          ? null
          : OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(tr('ui.retry')),
            ),
    );
  }
}

/// Renders an [AsyncValue] with the shared loading and error states.
class AsyncStateView<T> extends StatelessWidget {
  const AsyncStateView({
    super.key,
    required this.value,
    required this.data,
    this.onRetry,
    this.errorMessage,
    this.compact = false,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;

  /// Maps the error to a localised message.
  final String Function(Object error)? errorMessage;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return value.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      data: data,
      loading: () => LoadingState(compact: compact),
      error: (error, _) => compact
          ? Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Icon(Icons.error_outline_rounded, color: context.palette.danger, size: 20),
                  const SizedBox(width: 8),
                  Expanded(child: Text(errorMessage?.call(error) ?? tr('errors.generic'), style: context.text.bodySmall)),
                  if (onRetry != null) IconButton(onPressed: onRetry, icon: const Icon(Icons.refresh_rounded)),
                ],
              ),
            )
          : ErrorState(message: errorMessage?.call(error) ?? tr('errors.generic'), onRetry: onRetry),
    );
  }
}
