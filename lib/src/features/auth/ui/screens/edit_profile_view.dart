import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/auth_view_model.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/form_widgets.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/student_model.dart';
import '../widgets/profile_widget.dart';

/// Max avatar size accepted by the Storage rules.
const _maxAvatarBytes = 2 * 1024 * 1024;

/// Only the name and the photo can be changed by the student.
class EditProfileView extends ConsumerStatefulWidget {
  const EditProfileView({super.key});

  @override
  EditProfileViewState createState() => EditProfileViewState();
}

class EditProfileViewState extends ConsumerState<EditProfileView> {
  late final TextEditingController _tecName;

  @override
  void initState() {
    super.initState();
    _tecName = TextEditingController(text: ref.read(sessionProvider).user?.name ?? '');
  }

  @override
  void dispose() {
    _tecName.dispose();
    super.dispose();
  }

  void _notify(String message, {FeedbackType type = FeedbackType.success}) =>
      showAppSnackbar(context: context, message: message, type: type);

  Future<void> _pickPhoto() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    if (bytes.length >= _maxAvatarBytes) {
      return _notify(tr('errors.imageTooLarge'), type: FeedbackType.warning);
    }
    final contentType = _contentTypeOf(file.mimeType, file.name);
    if (contentType == null) {
      return _notify(tr('errors.invalidImage'), type: FeedbackType.warning);
    }
    final result = await ref
        .read(authViewModelProvider.notifier)
        .updatePhoto(bytes: bytes, contentType: contentType);
    if (!mounted) return;
    switch (result) {
      case Ok<String>():
        _notify(tr('editProfile.photoUpdated'));
      case Error<String>(:final error):
        _notify(errorMessage(error), type: FeedbackType.danger);
    }
  }

  Future<void> _save() async {
    final name = _tecName.text.trim();
    if (name.isEmpty || name.length > 64) {
      return _notify(tr('editProfile.invalidName'), type: FeedbackType.warning);
    }
    final result = await ref.read(authViewModelProvider.notifier).updateName(name);
    if (!mounted) return;
    switch (result) {
      case Ok<StudentModel>():
        _notify(tr('editProfile.saved'));
      case Error<StudentModel>(:final error):
        _notify(errorMessage(error), type: FeedbackType.danger);
    }
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(sessionProvider).user;
    final isLoading = ref.watch(authViewModelProvider).isLoading;

    return AppScaffold(
      title: tr('editProfile.title'),
      bottomBar: BottomActionBar(
        child: AppButton(
          label: tr('editProfile.save'),
          icon: Icons.check_rounded,
          expand: true,
          loading: isLoading,
          onPressed: student == null ? null : _save,
        ),
      ),
      body: student == null
          ? const LoadingState()
          : ListView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.lg, AppSpacing.page, AppSpacing.xxl),
              children: [
                ProfileWidget(imagePath: student.photo, name: student.name, isEdit: true, onClicked: _pickPhoto),
                const SizedBox(height: AppSpacing.md),
                Text(tr('editProfile.photoHint'), textAlign: TextAlign.center, style: context.text.bodySmall),
                const SizedBox(height: AppSpacing.xl),
                AppCard(
                  child: FormFields(
                    children: [
                      AppTextInput(
                        label: tr('editProfile.name'),
                        icon: Icons.person_rounded,
                        controller: _tecName,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _save(),
                      ),
                      _ReadOnlyField(icon: Icons.phone_rounded, label: tr('signup.phone'), value: student.phone),
                      if (student.email.isNotEmpty)
                        _ReadOnlyField(icon: Icons.alternate_email_rounded, label: 'E-mail', value: student.email),
                      _ReadOnlyField(icon: Icons.class_rounded, label: tr('signup.course'), value: student.course.name),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _ReadOnlyField extends StatelessWidget {
  const _ReadOnlyField({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: context.palette.muted),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.text.bodySmall),
                Text(value.isEmpty ? '—' : value, style: context.text.titleSmall),
              ],
            ),
          ),
          Icon(Icons.lock_outline_rounded, size: 16, color: context.palette.muted),
        ],
      ),
    );
  }
}

/// Storage only accepts JPEG, PNG and WebP avatars.
String? _contentTypeOf(String? mimeType, String fileName) {
  const allowed = {'image/jpeg', 'image/png', 'image/webp'};
  if (mimeType != null && allowed.contains(mimeType)) return mimeType;
  final name = fileName.toLowerCase();
  if (name.endsWith('.png')) return 'image/png';
  if (name.endsWith('.webp')) return 'image/webp';
  if (name.endsWith('.jpg') || name.endsWith('.jpeg')) return 'image/jpeg';
  return null;
}
