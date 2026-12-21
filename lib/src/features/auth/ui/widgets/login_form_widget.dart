import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/form_widgets.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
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
      showAppSnackbar(
        context: context,
        type: FeedbackType.warning,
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
        showAppSnackbar(
          context: context,
          message: tr('msn.welcomeBack', namedArgs: {'student': value.name}),
        );
      case Error<StudentModel>(:final error):
        showAppSnackbar(
          context: context,
          type: FeedbackType.warning,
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
    showAppSnackbar(context: context, type: FeedbackType.info, message: message);
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authViewModelProvider).isLoading;

    return AutofillGroup(
      child: FormFields(
        gap: AppSpacing.md,
        children: [
          AppTextInput(
            label: tr('login.phone'),
            textInputType: TextInputType.emailAddress,
            icon: Icons.person_outline_rounded,
            controller: _tecLogin,
            hintText: tr('login.phoneHint'),
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.username],
          ),
          AppTextInput(
            obscureText: true,
            label: tr('login.password'),
            textInputType: TextInputType.visiblePassword,
            icon: Icons.lock_outline_rounded,
            controller: _tecPassword,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            onSubmitted: (_) => _signIn(),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(onPressed: isLoading ? null : _forgotPassword, child: Text(tr('login.forgotPassword'))),
          ),
          AppButton(
            label: tr('login.btnLogin'),
            icon: Icons.login_rounded,
            expand: true,
            loading: isLoading,
            onPressed: _signIn,
          ),
          AppDivider(child: Text(tr('login.or'))),
          AppButton(
            label: tr('login.btnSignUp'),
            variant: AppButtonVariant.secondary,
            expand: true,
            onPressed: isLoading ? null : () => context.pushNamed('signup'),
          ),
        ],
      ),
    );
  }
}
