import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gold_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageCtrl = PageController();
  int _page = 0;

  final _slides = [
    _OnboardingSlide(
      imagePath: 'assets/images/onboarding/onboarding1_pc.png',
      titleWidget: RichText(
        textAlign: TextAlign.center,
        text: const TextSpan(
          children: [
            TextSpan(
              text: 'Welcome to\n',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w400,
                height: 1.3,
              ),
            ),
            TextSpan(
              text: 'Golden',
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 32,
                fontWeight: FontWeight.w900,
              ),
            ),
            TextSpan(
              text: 'Bezz',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
      subtitle: 'Premium Gaming. No Limits.',
      description: 'Top PCs, fast booking, instant QR access.\nPlay without waiting.',
    ),
    _OnboardingSlide(
      imagePath: 'assets/images/onboarding/onboarding2_setup.png',
      titleWidget: Text(
        'Play. Earn. Control.',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.w400,
          height: 1.3,
        ),
      ),
      subtitle: '',
      description: 'Get bonuses and cashback.\nManage your session directly from your phone.',
    ),
  ];

  Future<void> _complete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (mounted) Navigator.pushReplacementNamed(context, '/registration');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Global background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/onboarding/onboarding_bg.png',
              fit: BoxFit.cover,
            ),
          ),
          PageView.builder(
            controller: _pageCtrl,
            onPageChanged: (i) => setState(() => _page = i),
            itemCount: _slides.length,
            itemBuilder: (_, i) => _slides[i],
          ),
          Positioned(
            bottom: 48,
            left: 24,
            right: 24,
            child: GoldButton(
              label: _page == _slides.length - 1 ? 'Get Started!' : 'Next',
              onPressed: () {
                if (_page == _slides.length - 1) {
                  _complete();
                } else {
                  _pageCtrl.nextPage(
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  final String imagePath;
  final Widget titleWidget;
  final String subtitle;
  final String description;

  const _OnboardingSlide({
    required this.imagePath,
    required this.titleWidget,
    required this.subtitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        // Scaled-up image centred in the slide
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: Transform.scale(
              scale: 1.85,
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.image_not_supported,
                  color: AppColors.textSecondary,
                  size: 50,
                ),
              ),
            ),
          ),
        ),
        // Title block – pushed down from the top
        Positioned(
          top: 90,
          left: 32,
          right: 32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              titleWidget,
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: 24),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ],
          ),
        ),
        // Description pinned just above the button
        Positioned(
          bottom: 145,
          left: 32,
          right: 32,
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              height: 1.6,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
