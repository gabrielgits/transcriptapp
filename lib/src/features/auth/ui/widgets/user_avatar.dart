import 'package:bform/bform.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/config/ui/widgets/locales_widget.dart';

import '../view_models/auth_view_model.dart';
import '../view_models/session_view_model.dart';

/// App bar avatar opening the account sheet (profile, language, sign-out).
class UserAvatarWidget extends ConsumerWidget {
  const UserAvatarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photo = ref.watch(sessionProvider.select((s) => s.user?.photo ?? ''));
    return Container(
      margin: const EdgeInsets.only(right: 16),
      child: IconButton(
        icon: _Avatar(photo: photo, radius: 20),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (sheetContext) => Container(
              height: 350,
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  _UserInfo(
                    onProfile: () {
                      Navigator.pop(sheetContext);
                      context.pushNamed('profile');
                    },
                    onLogout: () {
                      Navigator.pop(sheetContext);
                      ref.read(authViewModelProvider.notifier).logout();
                    },
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(sheetContext),
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      backgroundColor: Colors.red,
                    ),
                    child: const Icon(Icons.arrow_downward_sharp, color: Colors.white),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.photo, required this.radius});

  final String photo;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      maxRadius: radius,
      backgroundColor: Theme.of(context).colorScheme.errorContainer,
      backgroundImage: photo.isEmpty ? null : NetworkImage(photo),
      child: photo.isEmpty ? const Icon(Icons.person) : null,
    );
  }
}

class _UserInfo extends ConsumerWidget {
  const _UserInfo({required this.onProfile, required this.onLogout});

  final VoidCallback onProfile;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const double space = 15;
    final user = ref.watch(sessionProvider).user;

    return Column(
      children: [
        _Avatar(photo: user?.photo ?? '', radius: 50),
        const SizedBox(height: space),
        Text(user?.name ?? '', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: space),
        const LocalesWidget(),
        const SizedBox(height: space),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            BformButton(
              colors: [Theme.of(context).colorScheme.primaryContainer],
              label: tr('home.profile'),
              onPressed: onProfile,
            ),
            const SizedBox(width: space),
            BformButton(
              colors: [Theme.of(context).colorScheme.errorContainer],
              label: tr('home.signout'),
              onPressed: onLogout,
            ),
          ],
        ),
      ],
    );
  }
}
