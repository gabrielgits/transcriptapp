import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transcriptapp/src/shared/widgets/feedback.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

import '../view_models/config_view_model.dart';

/// Opens the language picker as a bottom sheet.
Future<void> showLanguageSheet(BuildContext context) => showModalBottomSheet<void>(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, 0, AppSpacing.page, AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(tr('settings.languages'), style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            const LocalesWidget(),
          ],
        ),
      ),
    );

/// Selectable list of the supported languages.
class LocalesWidget extends ConsumerWidget {
  const LocalesWidget({super.key});

  static const _languages = [
    ('pt', Locale('pt', 'PT'), 'Português (Portugal)', 'assets/images/flags/flag_pt_pt.png'),
    ('en', Locale('en', 'US'), 'English', 'assets/images/flags/flag_en_us.png'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = context.locale.languageCode;
    return CardColumn(
      gap: AppSpacing.sm,
      children: [
        for (final (code, locale, name, flag) in _languages)
          AppCard(
            color: context.palette.cardMuted,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 12),
            border: code == current ? Border.all(color: AppColors.primary, width: 1.6) : null,
            onTap: () async {
              await context.setLocale(locale);
              try {
                await ref.read(configViewModelProvider.notifier).updateLocale(code);
              } catch (_) {
                if (context.mounted) {
                  showAppSnackbar(context: context, type: FeedbackType.danger, message: tr('config.localeError'));
                }
              }
            },
            child: Row(
              children: [
                CircleAvatar(radius: 16, backgroundImage: AssetImage(flag)),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: Text(name, style: context.text.titleSmall)),
                if (code == current) const Icon(Icons.check_circle_rounded, color: AppColors.primary),
              ],
            ),
          ),
      ],
    );
  }
}
