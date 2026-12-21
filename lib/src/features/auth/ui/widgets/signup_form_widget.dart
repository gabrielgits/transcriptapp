import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';
import 'package:transcriptapp/src/shared/widgets/form_widgets.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import '../view_models/auth_view_model.dart';

class SignupFormWidget extends StatelessWidget {
  const SignupFormWidget({
    super.key,
    required this.tecName,
    required this.tecPhone,
    required this.tecPassword,
    required this.tecConfirmPassword,
    required this.courseId,
    required this.onCourseChanged,
    required this.onSubmit,
    required this.goToLogin,
    this.loading = false,
  });

  final TextEditingController tecName;
  final TextEditingController tecPhone;
  final TextEditingController tecPassword;
  final TextEditingController tecConfirmPassword;
  final String? courseId;
  final ValueChanged<String?> onCourseChanged;
  final VoidCallback onSubmit;
  final VoidCallback goToLogin;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: FormFields(
        children: [
          AppTextInput(
            label: tr('signup.name'),
            icon: Icons.person_outline_rounded,
            controller: tecName,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.name],
          ),
          AppTextInput(
            label: tr('signup.phone'),
            textInputType: TextInputType.phone,
            icon: Icons.phone_outlined,
            controller: tecPhone,
            hintText: tr('login.phoneHint'),
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.telephoneNumber],
          ),
          _CoursePicker(courseId: courseId, onChanged: onCourseChanged),
          AppTextInput(
            label: tr('signup.password'),
            textInputType: TextInputType.visiblePassword,
            obscureText: true,
            icon: Icons.lock_outline_rounded,
            controller: tecPassword,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
          ),
          AppTextInput(
            label: tr('signup.confirmPassword'),
            textInputType: TextInputType.visiblePassword,
            obscureText: true,
            icon: Icons.verified_user_outlined,
            controller: tecConfirmPassword,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => onSubmit(),
          ),
          const SizedBox(height: AppSpacing.xs),
          AppButton(
            label: tr('signup.btnSignUp'),
            icon: Icons.person_add_alt_1_rounded,
            expand: true,
            loading: loading,
            onPressed: onSubmit,
          ),
          AppDivider(child: Text(tr('signup.or'))),
          AppButton(
            label: tr('signup.btnLogin'),
            variant: AppButtonVariant.secondary,
            expand: true,
            onPressed: loading ? null : goToLogin,
          ),
        ],
      ),
    );
  }
}

/// Course dropdown fed by the public `courseCatalog` collection.
class _CoursePicker extends ConsumerWidget {
  const _CoursePicker({required this.courseId, required this.onChanged});

  final String? courseId;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(courseCatalogProvider).when(
          loading: () => const LoadingState(compact: true),
          error: (error, _) => Row(
            children: [
              Expanded(child: Text(errorMessage(error), style: context.text.bodySmall)),
              IconButton(
                icon: const Icon(Icons.refresh_rounded),
                onPressed: () => ref.invalidate(courseCatalogProvider),
              ),
            ],
          ),
          data: (courses) {
            if (courses.isEmpty) return Text(tr('signup.noCourses'), style: context.text.bodySmall);
            return DropdownButtonFormField<String>(
              initialValue: courseId,
              isExpanded: true,
              borderRadius: AppRadius.mdAll,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              decoration: InputDecoration(
                labelText: tr('signup.course'),
                prefixIcon: const Icon(Icons.school_outlined, size: 20),
              ),
              items: [
                for (final course in courses)
                  DropdownMenuItem(
                    value: course.id,
                    child: Text(
                      course.room.isEmpty ? course.name : '${course.name} · ${course.room}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: onChanged,
            );
          },
        );
  }
}
