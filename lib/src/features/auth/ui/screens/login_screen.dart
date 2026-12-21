import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../widgets/auth_layout.dart';
import '../widgets/login_form_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: tr('login.welcome'),
      subtitle: tr('login.subtitle'),
      child: const LoginFormWidgets(),
    );
  }
}
