import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:transcriptapp/src/core/constants.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

/// First-run onboarding: three slides on the brand gradient.
class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key, required this.started});

  final VoidCallback started;

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  static const _slides = 3;
  final _pages = PageController();
  int _index = 0;
  Timer? _auto;

  @override
  void initState() {
    super.initState();
    _auto = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!_pages.hasClients) return;
      _pages.animateToPage((_index + 1) % _slides, duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic);
    });
  }

  @override
  void dispose() {
    _auto?.cancel();
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: context.palette.heroGradient),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.page),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(color: Colors.white, borderRadius: AppRadius.smAll),
                          child: Image.asset('assets/images/icons/app_icon.png', width: 28, height: 28),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(AppConstants.name, style: context.text.titleMedium!.copyWith(color: Colors.white)),
                      ],
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _pages,
                        itemCount: _slides,
                        onPageChanged: (i) => setState(() => _index = i),
                        itemBuilder: (context, i) => _Slide(
                          image: 'assets/images/landing/image${i + 1}.png',
                          title: tr('landing.title${i + 1}'),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 0; i < _slides; i++)
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: i == _index ? 28 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: i == _index ? 1 : 0.4),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    SizedBox(
                      width: double.infinity,
                      child: HeroButton(
                        label: tr('landing.btnStart'),
                        icon: Icons.arrow_forward_rounded,
                        onPressed: widget.started,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide({required this.image, required this.title});

  final String image;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.xl),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: AppRadius.xlAll,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 30, offset: const Offset(0, 14))],
            ),
            child: Image.asset(image, fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        Text(title, style: context.text.headlineMedium!.copyWith(color: Colors.white)),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }
}
