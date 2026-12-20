import 'package:alertshow/alertshow.dart';
import 'package:bform/bform.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/auth_view_model.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/loading_widget.dart';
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

  void _notify(String message, {AlertshowType type = AlertshowType.success}) =>
      alertshowSnackbar(context: context, message: message, type: type);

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
      return _notify(tr('errors.imageTooLarge'), type: AlertshowType.warning);
    }
    final contentType = _contentTypeOf(file.mimeType, file.name);
    if (contentType == null) {
      return _notify(tr('errors.invalidImage'), type: AlertshowType.warning);
    }
    final result = await ref
        .read(authViewModelProvider.notifier)
        .updatePhoto(bytes: bytes, contentType: contentType);
    if (!mounted) return;
    switch (result) {
      case Ok<String>():
        _notify(tr('editProfile.photoUpdated'));
      case Error<String>(:final error):
        _notify(errorMessage(error), type: AlertshowType.danger);
    }
  }

  Future<void> _save() async {
    final name = _tecName.text.trim();
    if (name.isEmpty || name.length > 64) {
      return _notify(tr('editProfile.invalidName'), type: AlertshowType.warning);
    }
    final result = await ref.read(authViewModelProvider.notifier).updateName(name);
    if (!mounted) return;
    switch (result) {
      case Ok<StudentModel>():
        _notify(tr('editProfile.saved'));
      case Error<StudentModel>(:final error):
        _notify(errorMessage(error), type: AlertshowType.danger);
    }
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(sessionProvider).user;
    final isLoading = ref.watch(authViewModelProvider).isLoading;

    return Scaffold(
      appBar: AppBar(title: Text(tr('editProfile.title'))),
      body: student == null || isLoading
          ? const Center(child: LoadingWidget())
          : ListView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              physics: const BouncingScrollPhysics(),
              children: [
                ProfileWidget(
                  imagePath: student.photo,
                  isEdit: true,
                  onClicked: _pickPhoto,
                ),
                const SizedBox(height: 24),
                BformTextInput(
                  label: tr('editProfile.name'),
                  icon: const Icon(Icons.person),
                  controller: _tecName,
                ),
                const SizedBox(height: 24),
                BformButton(
                  label: tr('editProfile.save'),
                  colors: [Theme.of(context).colorScheme.primary],
                  textColor: Theme.of(context).colorScheme.surface,
                  onPressed: _save,
                ),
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
