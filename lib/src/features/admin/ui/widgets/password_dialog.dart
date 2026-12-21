import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Asks for a new password (min. 6 characters, confirmed). Resolves to it or `null`.
Future<String?> showNewPasswordDialog(BuildContext context, {required String userName}) {
  return showDialog<String>(context: context, builder: (_) => _NewPasswordDialog(userName: userName));
}

class _NewPasswordDialog extends StatefulWidget {
  const _NewPasswordDialog({required this.userName});

  final String userName;

  @override
  State<_NewPasswordDialog> createState() => _NewPasswordDialogState();
}

class _NewPasswordDialogState extends State<_NewPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) Navigator.of(context).pop(_password.text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(tr('admin.accounts.resetPassword')),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tr('admin.accounts.resetPasswordFor', namedArgs: {'name': widget.userName})),
              const SizedBox(height: 16),
              PasswordFormField(
                controller: _password,
                labelKey: 'admin.accounts.newPassword',
                obscure: _obscure,
                onToggle: () => setState(() => _obscure = !_obscure),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _confirm,
                obscureText: _obscure,
                decoration: InputDecoration(labelText: tr('admin.accounts.confirmPassword')),
                validator: (v) => v != _password.text ? tr('admin.validation.passwordMismatch') : null,
                onFieldSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(tr('admin.common.cancel'))),
        FilledButton(onPressed: _submit, child: Text(tr('admin.common.save'))),
      ],
    );
  }
}

/// Password field with visibility toggle and the backend's 6-character minimum.
class PasswordFormField extends StatelessWidget {
  const PasswordFormField({
    super.key,
    required this.controller,
    required this.obscure,
    required this.onToggle,
    this.labelKey = 'admin.accounts.password',
  });

  final TextEditingController controller;
  final bool obscure;
  final VoidCallback onToggle;
  final String labelKey;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: tr(labelKey),
        suffixIcon: IconButton(
          tooltip: tr(obscure ? 'admin.accounts.showPassword' : 'admin.accounts.hidePassword'),
          icon: Icon(obscure ? Icons.visibility : Icons.visibility_off),
          onPressed: onToggle,
        ),
      ),
      validator: (v) => (v ?? '').length < 6 ? tr('admin.validation.passwordMin') : null,
    );
  }
}
