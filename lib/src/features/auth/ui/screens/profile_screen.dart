import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/auth_view_model.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/features/config/ui/widgets/locales_widget.dart';
import 'package:transcriptapp/src/features/home/ui/widgets/student_page.dart';
import 'package:transcriptapp/src/features/notifications/ui/view_models/notifications_view_model.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

/// Profile tab: identity card, course card and account settings.
class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final student = ref.watch(sessionProvider).user;
    final unread = ref.watch(unreadNotificationsCountProvider).valueOrNull ?? 0;
    if (student == null) return const Scaffold(body: LoadingState());
    final course = student.course;
    final contact = student.email.isNotEmpty ? student.email : student.phone;

    return StudentPage(
      title: tr('profile.title'),
      children: [
        AppCard(
          onTap: () => context.pushNamed('profile-edit'),
          child: Row(
            children: [
              AppAvatar(photo: student.photo, name: student.name, radius: 26),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(student.name, style: context.text.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(contact, style: context.text.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              StatusPill(label: tr('profile.student'), tone: AppTone.blue, solid: true, icon: Icons.school_rounded),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        PromoCard(
          title: course.room.isEmpty ? course.name : '${course.name} · ${course.room}',
          subtitle: course.teacherName.isEmpty
              ? null
              : '${tr('profile.teacher')}: ${course.teacherName}${course.teacherEmail.isEmpty ? '' : '\n${course.teacherEmail}'}',
          icon: Icons.class_rounded,
        ),
        SectionHeader(title: tr('profile.account')),
        CardColumn(
          gap: AppSpacing.sm,
          children: [
            SettingsRow(
              icon: Icons.badge_rounded,
              tone: AppTone.orange,
              label: tr('profile.personalDetails'),
              onTap: () => context.pushNamed('profile-edit'),
            ),
            SettingsRow(
              icon: Icons.lock_rounded,
              tone: AppTone.blue,
              label: tr('profile.changePassword'),
              onTap: () => context.pushNamed('changepassword'),
            ),
            SettingsRow(
              icon: Icons.notifications_rounded,
              tone: AppTone.green,
              label: tr('notifications.title'),
              trailing: unread > 0
                  ? StatusPill(label: '$unread', tone: AppTone.red, solid: true)
                  : null,
              onTap: () => context.pushNamed('notifications'),
            ),
            SettingsRow(
              icon: Icons.translate_rounded,
              tone: AppTone.purple,
              label: tr('settings.languages'),
              subtitle: context.locale.languageCode == 'pt' ? 'Português' : 'English',
              onTap: () => showLanguageSheet(context),
            ),
          ],
        ),
        SectionHeader(title: tr('profile.more')),
        CardColumn(
          gap: AppSpacing.sm,
          children: [
            SettingsRow(
              icon: Icons.info_rounded,
              tone: AppTone.neutral,
              label: tr('profile.about'),
              onTap: () => context.pushNamed('about'),
            ),
            SettingsRow(
              icon: Icons.logout_rounded,
              label: tr('home.signout'),
              destructive: true,
              onTap: () async {
                final confirmed = await showConfirmDialog(
                  context: context,
                  title: tr('home.signout'),
                  content: Text(tr('profile.signoutConfirm')),
                  noButton: tr('testeDetails.no'),
                  yesButton: tr('home.signout'),
                  destructive: true,
                );
                if (confirmed) await ref.read(authViewModelProvider.notifier).logout();
              },
            ),
          ],
        ),
      ],
    );
  }
}
