import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/utils/phone_email.dart';

import '../view_models/admin_accounts_view_model.dart';
import 'admin_feedback.dart';
import 'password_dialog.dart';

/// Creates a teacher/admin ([courseId] == null, e-mail login) or a student of
/// [courseId] (phone login) through the `createUser` callable.
Future<void> showAccountFormDialog(BuildContext context, {String? courseId}) {
  return showDialog<void>(context: context, builder: (_) => _AccountFormDialog(courseId: courseId));
}

final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

class _AccountFormDialog extends ConsumerStatefulWidget {
  const _AccountFormDialog({this.courseId});

  final String? courseId;

  bool get isStudent => courseId != null;

  @override
  ConsumerState<_AccountFormDialog> createState() => _AccountFormDialogState();
}

class _AccountFormDialogState extends ConsumerState<_AccountFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _login = TextEditingController();
  final _password = TextEditingController();
  String _role = 'teacher';
  bool _obscure = true;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _login.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final controller = ref.read(accountsControllerProvider.notifier);
    final result = widget.isStudent
        ? await controller.createStudent(
            name: _name.text,
            phone: _login.text,
            password: _password.text,
            courseId: widget.courseId!,
          )
        : await controller.createStaff(
            name: _name.text,
            email: _login.text,
            password: _password.text,
            role: _role,
          );
    if (!mounted) return;
    setState(() => _saving = false);
    if (showResult(context, result, successKey: 'admin.accounts.created')) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(tr(widget.isStudent ? 'admin.students.create' : 'admin.staff.create')),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const ValueKey('account-name'),
                controller: _name,
                autofocus: true,
                maxLength: 64,
                decoration: InputDecoration(labelText: tr('admin.accounts.name')),
                validator: (v) => (v ?? '').trim().isEmpty ? tr('admin.validation.required') : null,
              ),
              TextFormField(
                key: const ValueKey('account-login'),
                controller: _login,
                keyboardType: widget.isStudent ? TextInputType.phone : TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: tr(widget.isStudent ? 'admin.accounts.phone' : 'admin.accounts.email'),
                  helperText: widget.isStudent ? tr('admin.students.phoneHelper') : null,
                ),
                validator: (v) {
                  final value = (v ?? '').trim();
                  if (value.isEmpty) return tr('admin.validation.required');
                  if (widget.isStudent) return isValidPhone(value) ? null : tr('errors.invalidPhone');
                  return _emailPattern.hasMatch(value) ? null : tr('admin.validation.email');
                },
              ),
              const SizedBox(height: 8),
              PasswordFormField(
                controller: _password,
                obscure: _obscure,
                onToggle: () => setState(() => _obscure = !_obscure),
              ),
              if (!widget.isStudent) ...[
                const SizedBox(height: 16),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(value: 'teacher', label: Text(tr('admin.roles.teacher'))),
                    ButtonSegment(value: 'admin', label: Text(tr('admin.roles.admin'))),
                  ],
                  selected: {_role},
                  onSelectionChanged: (s) => setState(() => _role = s.first),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: Text(tr('admin.common.cancel')),
        ),
        FilledButton(
          key: const ValueKey('account-save'),
          onPressed: _saving ? null : _submit,
          child: _saving
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(tr('admin.common.create')),
        ),
      ],
    );
  }
}
