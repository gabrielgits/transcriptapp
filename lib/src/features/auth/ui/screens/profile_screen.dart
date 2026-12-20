import 'package:bform/bform.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/shared/widgets/loading_widget.dart';

import '../../../attendances/ui/widgets/numbers_widget.dart';
import '../widgets/profile_widget.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final student = ref.watch(sessionProvider).user;

    return Scaffold(
      appBar: AppBar(title: Text(tr('profile.title'))),
      body: student == null
          ? const Center(child: LoadingWidget())
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  ProfileWidget(
                    imagePath: student.photo,
                    onClicked: () => context.pushNamed('profile-edit'),
                  ),
                  const SizedBox(height: 24),
                  Text(student.name, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(student.phone, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Text(
                    student.course.room.isEmpty
                        ? student.course.name
                        : '${student.course.name} - ${student.course.room}',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  if (student.course.teacherName.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      '${tr('profile.teacher')}: ${student.course.teacherName}',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                  if (student.course.teacherEmail.isNotEmpty)
                    Text(
                      student.course.teacherEmail,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BformButton(
                        label: tr('profile.edit'),
                        colors: [Theme.of(context).colorScheme.primary],
                        textColor: Theme.of(context).colorScheme.surface,
                        onPressed: () => context.pushNamed('profile-edit'),
                      ),
                      const SizedBox(width: 12),
                      BformButton(
                        label: tr('profile.changePassword'),
                        colors: [Theme.of(context).colorScheme.secondary],
                        textColor: Theme.of(context).colorScheme.surface,
                        onPressed: () => context.pushNamed('changepassword'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const NumbersWidget(),
                  const SizedBox(height: 48),
                ],
              ),
            ),
    );
  }
}
