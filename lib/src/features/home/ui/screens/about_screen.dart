import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:transcriptapp/src/core/constants.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';
import 'package:transcriptapp/src/utils/open_url.dart';

/// About the app, the school and how to reach support.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: tr('profile.about'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.sm, AppSpacing.page, AppSpacing.xxl),
        children: [
          HeroCard(
            header: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(color: Colors.white, borderRadius: AppRadius.mdAll),
                child: Image.asset('assets/images/icons/app_icon.png', width: 44, height: 44),
              ),
            ),
            label: '${tr('about.version')} ${AppConstants.version}',
            value: Text(AppConstants.name, style: context.text.displaySmall!.copyWith(color: Colors.white)),
            caption: Text(tr('msn.welcome')),
          ),
          const SizedBox(height: AppSpacing.md),
          PromoCard(title: AppConstants.schoolName, subtitle: tr('about.school'), icon: Icons.school_rounded),
          SectionHeader(title: tr('home.reviews')),
          CardColumn(
            gap: AppSpacing.sm,
            children: [
              SettingsRow(
                icon: Icons.phone_rounded,
                tone: AppTone.green,
                label: AppConstants.suporteContacto,
                subtitle: tr('about.call'),
                onTap: () => OpenUrl('tel:${AppConstants.suporteContacto}'),
              ),
              SettingsRow(
                icon: Icons.mail_rounded,
                tone: AppTone.blue,
                label: AppConstants.suporteEmail,
                subtitle: tr('about.email'),
                onTap: () => OpenUrl('mailto:${AppConstants.suporteEmail}'),
              ),
              SettingsRow(
                icon: Icons.code_rounded,
                tone: AppTone.purple,
                label: AppConstants.dev,
                subtitle: AppConstants.suporteLink,
                onTap: () => OpenUrl(AppConstants.suporteLink),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(AppConstants.copyrith, textAlign: TextAlign.center, style: context.text.bodySmall),
        ],
      ),
    );
  }
}
