import 'package:alertshow/alertshow.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/utils/phone_email.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/student_model.dart';
import '../view_models/auth_view_model.dart';
import '../widgets/signup_form_widget.dart';

/// Student self sign-up (phone + password + course).
/// On success the router moves the new student to /home.
class SignupView extends ConsumerStatefulWidget {
  const SignupView({super.key});

  @override
  ConsumerState<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends ConsumerState<SignupView> {
  final _tecName = TextEditingController();
  final _tecPhone = TextEditingController();
  final _tecPassword = TextEditingController();
  final _tecConfirmPassword = TextEditingController();
  String? _courseId;

  @override
  void dispose() {
    _tecName.dispose();
    _tecPhone.dispose();
    _tecPassword.dispose();
    _tecConfirmPassword.dispose();
    super.dispose();
  }

  void _warn(String message) => alertshowSnackbar(
        context: context,
        type: AlertshowType.warning,
        message: message,
      );

  Future<void> _submit() async {
    final name = _tecName.text.trim();
    final phone = _tecPhone.text.trim();
    final password = _tecPassword.text;
    final courseId = _courseId;

    if (name.isEmpty || phone.isEmpty || password.isEmpty) {
      return _warn(tr('errors.fillAll'));
    }
    if (courseId == null) return _warn(tr('signup.selectCourse'));
    if (!isValidPhone(phone)) return _warn(tr('errors.invalidPhone'));
    if (password.length < 6) return _warn(tr('errors.weakPassword'));
    if (password != _tecConfirmPassword.text) return _warn(tr('signup.notMatch'));

    final result = await ref.read(authViewModelProvider.notifier).signup(
          name: name,
          phone: phone,
          password: password,
          courseId: courseId,
        );
    if (!mounted) return;
    switch (result) {
      case Ok<StudentModel>():
        alertshowSnackbar(context: context, message: tr('signup.success'));
      case Error<StudentModel>(:final error):
        _warn(errorMessage(error));
    }
  }

  @override
  Widget build(BuildContext context) {
    const space = 20.0;
    final isLoading = ref.watch(authViewModelProvider).isLoading;

    return Scaffold(
      appBar: AppBar(title: Text(tr('signup.title'))),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: space),
                  Text(
                    tr('signup.subtitle'),
                    style: TextStyle(color: Theme.of(context).colorScheme.secondary),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(space),
                    child: SignupFormWidget(
                      tecName: _tecName,
                      tecPhone: _tecPhone,
                      tecPassword: _tecPassword,
                      tecConfirmPassword: _tecConfirmPassword,
                      courseId: _courseId,
                      onCourseChanged: (value) => setState(() => _courseId = value),
                      onSubmit: _submit,
                      goToLogin: () => context.canPop() ? context.pop() : context.goNamed('login'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
