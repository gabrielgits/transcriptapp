import 'package:bform/bform.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/shared/widgets/error_message.dart';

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
  });

  final TextEditingController tecName;
  final TextEditingController tecPhone;
  final TextEditingController tecPassword;
  final TextEditingController tecConfirmPassword;
  final String? courseId;
  final ValueChanged<String?> onCourseChanged;
  final VoidCallback onSubmit;
  final VoidCallback goToLogin;

  @override
  Widget build(BuildContext context) {
    const space = 20.0;
    return BformForm(
      border: Border.all(color: Theme.of(context).colorScheme.primary),
      child: Column(
        children: [
          BformTextInput(
            label: tr('signup.name'),
            icon: const Icon(Icons.person),
            controller: tecName,
          ),
          const SizedBox(height: space),
          BformTextInput(
            label: tr('signup.phone'),
            textInputType: TextInputType.phone,
            icon: const Icon(Icons.phone),
            controller: tecPhone,
            hintText: 'Ex: 923123456',
          ),
          const SizedBox(height: space),
          _CoursePicker(courseId: courseId, onChanged: onCourseChanged),
          const SizedBox(height: space),
          BformTextInput(
            label: tr('signup.password'),
            textInputType: TextInputType.visiblePassword,
            obscureText: true,
            icon: const Icon(Icons.lock),
            controller: tecPassword,
          ),
          const SizedBox(height: space),
          BformTextInput(
            label: tr('signup.confirmPassword'),
            textInputType: TextInputType.visiblePassword,
            obscureText: true,
            icon: const Icon(Icons.lock_clock_sharp),
            controller: tecConfirmPassword,
          ),
          const SizedBox(height: space),
          BformButton(
            label: tr('signup.btnSignUp'),
            colors: [Theme.of(context).colorScheme.secondary],
            textColor: Colors.white,
            fontSize: 20,
            onPressed: onSubmit,
          ),
          const SizedBox(height: space),
          BformDivider(child: Text(tr('signup.or'))),
          const SizedBox(height: space),
          BformButton(
            label: tr('signup.btnLogin'),
            colors: [Theme.of(context).colorScheme.primary],
            textColor: Colors.white,
            fontSize: 20,
            onPressed: goToLogin,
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
          loading: () => const LinearProgressIndicator(),
          error: (error, _) => Row(
            children: [
              Expanded(child: Text(errorMessage(error))),
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () => ref.invalidate(courseCatalogProvider),
              ),
            ],
          ),
          data: (courses) {
            if (courses.isEmpty) return Text(tr('signup.noCourses'));
            return DropdownButtonFormField<String>(
              initialValue: courseId,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: tr('signup.course'),
                prefixIcon: const Icon(Icons.school),
                border: const OutlineInputBorder(),
              ),
              items: [
                for (final course in courses)
                  DropdownMenuItem(
                    value: course.id,
                    child: Text(
                      course.room.isEmpty ? course.name : '${course.name} - ${course.room}',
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
