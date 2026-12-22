import 'package:flutter/material.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/brand_logo.dart';
import '../../../shared/widgets/circle_back_button.dart';
import '../data/onboarding_data.dart';
import '../models/onboarding_page.dart';
import '../widgets/onboarding_dots.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _index = 0;

  bool get _isLast => _index == onboardingPages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int index) => _pageController.animateToPage(
    index,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeOutCubic,
  );

  void _next() {
    if (_isLast) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    } else {
      _goTo(_index + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goTo(_index - 1);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: BrandLogo(),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: onboardingPages.length,
                  onPageChanged: (index) => setState(() => _index = index),
                  itemBuilder: (context, index) =>
                      _OnboardingPageView(index: index),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                child: SizedBox(
                  height: 62,
                  child: Row(
                    children: [
                      if (_index > 0)
                        CircleBackButton(
                          size: 60,
                          onPressed: () => _goTo(_index - 1),
                        ),
                      const Spacer(),
                      AppButton(
                        label: _isLast ? 'Mulai Sekarang' : 'Lanjut',
                        trailingIcon: _isLast ? null : AppIcons.chevronRight,
                        raised: true,
                        expand: false,
                        height: 60,
                        onPressed: _next,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({required this.index});

  final int index;

  OnboardingPage get _page => onboardingPages[index];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 256),
                child: Image.asset(_page.image),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 60),
                    child: Text(_page.title, style: AppTextStyles.heading),
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(right: 40),
                    child: Text(
                      _page.description,
                      style: AppTextStyles.bodySmall,
                    ),
                  ),
                  const SizedBox(height: 14),
                  OnboardingDots(count: onboardingPages.length, index: index),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
