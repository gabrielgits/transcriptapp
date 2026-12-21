import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import 'admin_feedback.dart';

/// Renders an [AsyncValue] with consistent loading and error (retry) states.
class AdminAsyncView<T> extends StatelessWidget {
  const AdminAsyncView({super.key, required this.value, required this.data, this.onRetry});

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return AsyncStateView<T>(value: value, data: data, onRetry: onRetry, errorMessage: adminErrorMessage);
  }
}

class AdminErrorState extends StatelessWidget {
  const AdminErrorState({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => ErrorState(message: message, onRetry: onRetry);
}

class AdminEmptyState extends StatelessWidget {
  const AdminEmptyState({super.key, required this.message, this.icon = Icons.inbox_rounded, this.action});

  final String message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) => EmptyState(message: message, icon: icon, action: action);
}
