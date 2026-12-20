import 'package:bform/bform.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ftcontrol/ftcontrol.dart';

import '../../features/auth/ui/view_models/auth_view_model.dart';

/// Generic error block. Offers a sign-out, which brings the user back to the
/// login screen (the router reacts to the auth state).
class ShowErrorView extends ConsumerWidget {
  const ShowErrorView({
    super.key,
    required this.detail,
    required this.title,
    this.buttonText = 'Refresh',
    required this.onPressed,
  });
  final String detail;
  final String title;
  final String buttonText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(detail, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          FtcontrolView(
            text: tr('msn.logoutMsn'),
            type: FtcontrolType.warning,
          ),
          const SizedBox(height: 16),
          BformButton(
            label: tr('msn.logoutBtn'),
            fontSize: 16,
            colors: [Theme.of(context).primaryColor],
            onPressed: () => ref.read(authViewModelProvider.notifier).logout(),
          ),
        ],
      ),
    );
  }
}
