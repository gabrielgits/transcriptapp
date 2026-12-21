import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/form_widgets.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../view_models/auth_view_model.dart';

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
      showAppSnackbar(
        context: context,
        message: tr('changePwd.notMatch'),
        type: FeedbackType.warning,
      );
      return;
    }
    if (tecNewPassword.text.length < 6) {
      showAppSnackbar(
        context: context,
        message: tr('errors.weakPassword'),
        type: FeedbackType.warning,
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
        showAppSnackbar(
          context: context,
          message: errorMessage(error),
          type: FeedbackType.danger,
        );
      case Ok<String>():
        showAppSnackbar(context: context, message: tr('changePwd.success'));
        context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authViewModelProvider).isLoading;

    return AppScaffold(
      title: tr('changePwd.title'),
      bottomBar: BottomActionBar(
        child: AppButton(
          label: tr('changePwd.btnChange'),
          icon: Icons.lock_reset_rounded,
          expand: true,
          loading: isLoading,
          onPressed: _change,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.sm, AppSpacing.page, AppSpacing.xxl),
        children: [
          HeroCard(
            style: HeroStyle.dark,
            label: tr('changePwd.title'),
            value: Text(tr('changePwd.subtitle'), style: context.text.titleMedium!.copyWith(color: Colors.white)),
            trailing: const Icon(Icons.shield_rounded),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            child: FormFields(
              children: [
                AppTextInput(
                  label: tr('changePwd.oldPassword'),
                  textInputType: TextInputType.visiblePassword,
                  obscureText: true,
                  icon: Icons.lock_outline_rounded,
                  controller: tecOldPassword,
                  textInputAction: TextInputAction.next,
                ),
                AppTextInput(
                  label: tr('changePwd.newPassword'),
                  textInputType: TextInputType.visiblePassword,
                  obscureText: true,
                  icon: Icons.lock_reset_rounded,
                  controller: tecNewPassword,
                  textInputAction: TextInputAction.next,
                ),
                AppTextInput(
                  label: tr('changePwd.confirmPassword'),
                  textInputType: TextInputType.visiblePassword,
                  obscureText: true,
                  icon: Icons.verified_user_outlined,
                  controller: tecConfirmPassword,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _change(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
