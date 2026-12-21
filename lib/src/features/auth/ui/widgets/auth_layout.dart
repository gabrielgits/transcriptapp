import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/core/constants.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

/// Frame of the signed-out screens: cyan hero with the logo and a title,
/// and the form in a white card. Side by side on wide screens.
class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.title, required this.subtitle, required this.child, this.footer});

  final String title;
  final String subtitle;
  final Widget child;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final canPop = GoRouter.of(context).canPop();
    final form = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(padding: const EdgeInsets.all(AppSpacing.xl), child: child),
        if (footer != null) ...[const SizedBox(height: AppSpacing.lg), footer!],
      ],
    );

    return Scaffold(
      backgroundColor: context.palette.background,
      body: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth >= 900) {
          return Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: _Hero(title: title, subtitle: subtitle, canPop: canPop, expanded: true),
                ),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.xxl),
                    child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 440), child: form),
                  ),
                ),
              ),
            ],
          );
        }
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Hero(title: title, subtitle: subtitle, canPop: canPop),
              Transform.translate(
                offset: const Offset(0, -36),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Padding(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page), child: form),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.title, required this.subtitle, required this.canPop, this.expanded = false});

  final String title;
  final String subtitle;
  final bool canPop;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final radius = expanded ? AppRadius.xlAll : const BorderRadius.vertical(bottom: Radius.circular(36));
    return Container(
      decoration: BoxDecoration(gradient: context.palette.heroGradient, borderRadius: radius),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(AppSpacing.page, AppSpacing.md, AppSpacing.page, expanded ? AppSpacing.xxl : 64),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: expanded ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (canPop) ...[
                    CircleIconButton(
                      icon: Icons.keyboard_return_rounded,
                      background: Colors.white.withValues(alpha: 0.2),
                      foreground: Colors.white,
                      onPressed: () => context.pop(),
                    ),
                    const SizedBox(width: AppSpacing.md),
                  ],
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Colors.white, borderRadius: AppRadius.smAll),
                    child: Image.asset('assets/images/icons/app_icon.png', width: 28, height: 28),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(AppConstants.name, style: context.text.titleMedium!.copyWith(color: Colors.white)),
                ],
              ),
              SizedBox(height: expanded ? 0 : AppSpacing.xxl),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: (expanded ? context.text.displaySmall : context.text.headlineLarge)!.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(subtitle, style: context.text.bodyLarge!.copyWith(color: Colors.white.withValues(alpha: 0.85))),
                  if (expanded) ...[
                    const SizedBox(height: AppSpacing.xl),
                    Text(AppConstants.schoolName, style: context.text.bodySmall!.copyWith(color: Colors.white70)),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
