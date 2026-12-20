import 'package:bform/bform.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/ui/screens/login_screen.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/auth_view_model.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/features/config/ui/view_models/config_view_model.dart';
import 'package:transcriptapp/src/shared/widgets/loading_widget.dart';

import 'landing_screen.dart';

/// Entry screen. Signed-in users are redirected by the router
/// (students -> /home, staff -> /admin); here we only show the
/// landing page (first run), the login, or a missing-profile notice.
class AppInit extends ConsumerWidget {
  const AppInit({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    const loading = Scaffold(body: Center(child: LoadingWidget()));

    switch (session.status) {
      case SessionStatus.loading:
      case SessionStatus.student:
      case SessionStatus.staff:
        return loading;
      case SessionStatus.profileMissing:
        return const _ProfileMissingView();
      case SessionStatus.signedOut:
        break;
    }

    return ref.watch(configViewModelProvider).when(
          loading: () => loading,
          // Without a stored config treat it as a first run.
          error: (_, __) => const _Landing(),
          data: (config) => config.id > 0 ? const LoginScreen() : const _Landing(),
        );
  }
}

class _Landing extends ConsumerWidget {
  const _Landing();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return LandingScreen(
      started: () async {
        await ref.read(configViewModelProvider.notifier).createConfig();
        if (context.mounted) context.goNamed('login');
      },
    );
  }
}

class _ProfileMissingView extends ConsumerWidget {
  const _ProfileMissingView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person_off, size: 72),
              const SizedBox(height: 16),
              Text(tr('errors.profileNotFound'), textAlign: TextAlign.center),
              const SizedBox(height: 16),
              BformButton(
                label: tr('home.signout'),
                colors: [Theme.of(context).colorScheme.primary],
                textColor: Theme.of(context).colorScheme.surface,
                onPressed: () => ref.read(authViewModelProvider.notifier).logout(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
