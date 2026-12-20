import 'package:alertshow/alertshow.dart';
import 'package:bform/bform.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/loading_widget.dart';
import 'package:transcriptapp/src/utils/responsive_helper.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/student_model.dart';
import '../view_models/auth_view_model.dart';

/// Login with phone (students) or e-mail (staff) + password.
/// Navigation after sign-in is handled by the router redirect.
class LoginFormWidgets extends ConsumerStatefulWidget {
  const LoginFormWidgets({super.key});

  @override
  ConsumerState<LoginFormWidgets> createState() => _LoginFormWidgetsState();
}

class _LoginFormWidgetsState extends ConsumerState<LoginFormWidgets> {
  final _tecLogin = TextEditingController();
  final _tecPassword = TextEditingController();

  @override
  void dispose() {
    _tecLogin.dispose();
    _tecPassword.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final login = _tecLogin.text.trim();
    final password = _tecPassword.text;
    if (login.isEmpty || password.isEmpty) {
      alertshowSnackbar(
        context: context,
        type: AlertshowType.warning,
        message: tr('errors.fillAll'),
      );
      return;
    }
    final result = await ref
        .read(authViewModelProvider.notifier)
        .signIn(login: login, password: password);
    if (!mounted) return;
    switch (result) {
      case Ok<StudentModel>(:final value):
        alertshowSnackbar(
          context: context,
          message: tr('msn.welcomeBack', namedArgs: {'student': value.name}),
        );
      case Error<StudentModel>(:final error):
        alertshowSnackbar(
          context: context,
          type: AlertshowType.warning,
          message: errorMessage(error),
        );
    }
  }

  Future<void> _forgotPassword() async {
    final result = await ref
        .read(authViewModelProvider.notifier)
        .forgotPassword(_tecLogin.text.trim());
    if (!mounted) return;
    final message = switch (result) {
      Ok<String>() => tr('login.forgotPasswordInfo'),
      Error<String>(:final error) => errorMessage(error),
    };
    alertshowSnackbar(context: context, type: AlertshowType.info, message: message);
  }

  @override
  Widget build(BuildContext context) {
    const space = 10.0;
    final isLoading = ref.watch(authViewModelProvider).isLoading;

    return BformForm(
      width: ResponsiveHelper.isMobile(context) ? null : 400,
      border: Border.all(color: Theme.of(context).colorScheme.primary),
      child: isLoading
          ? const Center(child: LoadingWidget())
          : Column(
              children: [
                BformTextInput(
                  label: tr('login.phone'),
                  textInputType: TextInputType.emailAddress,
                  icon: const Icon(Icons.phone),
                  controller: _tecLogin,
                  hintText: tr('login.phoneHint'),
                ),
                const SizedBox(height: space),
                BformTextInput(
                  obscureText: true,
                  label: tr('login.password'),
                  textInputType: TextInputType.visiblePassword,
                  icon: const Icon(Icons.password),
                  controller: _tecPassword,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _forgotPassword,
                    child: Text(tr('login.forgotPassword')),
                  ),
                ),
                BformButton(
                  label: tr('login.btnLogin'),
                  colors: [Theme.of(context).colorScheme.primary],
                  textColor: Theme.of(context).colorScheme.surface,
                  fontSize: 20,
                  onPressed: _signIn,
                ),
                const SizedBox(height: space),
                BformDivider(child: Text(tr('login.or'))),
                const SizedBox(height: space),
                BformButton(
                  label: tr('login.btnSignUp'),
                  colors: [Theme.of(context).colorScheme.secondary],
                  textColor: Theme.of(context).colorScheme.surface,
                  fontSize: 18,
                  onPressed: () => context.pushNamed('signup'),
                ),
              ],
            ),
    );
  }
}
