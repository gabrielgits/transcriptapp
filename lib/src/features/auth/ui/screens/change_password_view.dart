import 'package:alertshow/alertshow.dart';
import 'package:bform/bform.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../view_models/auth_view_model.dart';
import '../view_models/session_view_model.dart';

class ChangePasswordView extends ConsumerStatefulWidget {
  const ChangePasswordView({super.key});

  @override
  ChangePasswordViewState createState() => ChangePasswordViewState();
}

class ChangePasswordViewState extends ConsumerState<ChangePasswordView> {
  final tecOldPassword = TextEditingController();
  final tecNewPassword = TextEditingController();
  final tecConfirmPassword = TextEditingController();

  @override
  void dispose() {
    tecOldPassword.dispose();
    tecNewPassword.dispose();
    tecConfirmPassword.dispose();
    super.dispose();
  }

  Future<void> _change() async {
    if (tecNewPassword.text != tecConfirmPassword.text) {
      alertshowSnackbar(
        context: context,
        message: tr('changePwd.notMatch'),
        type: AlertshowType.warning,
      );
      return;
    }
    if (tecNewPassword.text.length < 6) {
      alertshowSnackbar(
        context: context,
        message: tr('errors.weakPassword'),
        type: AlertshowType.warning,
      );
      return;
    }

    final result = await ref.read(authViewModelProvider.notifier).changePassword(
          oldPassword: tecOldPassword.text,
          newPassword: tecNewPassword.text,
        );
    if (!mounted) return;

    tecOldPassword.clear();
    tecNewPassword.clear();
    tecConfirmPassword.clear();

    switch (result) {
      case Error<String>(:final error):
        alertshowSnackbar(
          context: context,
          message: errorMessage(error),
          type: AlertshowType.danger,
        );
      case Ok<String>():
        alertshowSnackbar(context: context, message: tr('changePwd.success'));
        context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    const space = 20.0;
    final isLoading = ref.watch(authViewModelProvider).isLoading;
    final name = ref.watch(sessionProvider).user?.name ?? '';

    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(title: Text(tr('changePwd.title'))),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const SizedBox(height: space),
            Text(
              tr('changePwd.subtitle'),
              style: TextStyle(color: Theme.of(context).colorScheme.secondary),
            ),
            const SizedBox(height: space),
            Padding(
              padding: const EdgeInsets.all(space),
              child: BformForm(
                border: Border.all(color: Theme.of(context).colorScheme.primary),
                child: Column(
                  children: [
                    Text(name),
                    const SizedBox(height: space),
                    const BformDivider(),
                    BformTextInput(
                      label: tr('changePwd.oldPassword'),
                      textInputType: TextInputType.visiblePassword,
                      obscureText: true,
                      icon: const Icon(Icons.lock),
                      controller: tecOldPassword,
                    ),
                    const SizedBox(height: space),
                    BformTextInput(
                      label: tr('changePwd.newPassword'),
                      textInputType: TextInputType.visiblePassword,
                      obscureText: true,
                      icon: const Icon(Icons.lock_clock_outlined),
                      controller: tecNewPassword,
                    ),
                    const SizedBox(height: space),
                    BformTextInput(
                      label: tr('changePwd.confirmPassword'),
                      textInputType: TextInputType.visiblePassword,
                      obscureText: true,
                      icon: const Icon(Icons.lock_clock_sharp),
                      controller: tecConfirmPassword,
                    ),
                    const SizedBox(height: space),
                    BformButton(
                      label: tr('changePwd.btnChange'),
                      colors: [Theme.of(context).colorScheme.primary],
                      textColor: Theme.of(context).colorScheme.surface,
                      fontSize: 20,
                      onPressed: _change,
                    ),
                    const SizedBox(height: space),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
