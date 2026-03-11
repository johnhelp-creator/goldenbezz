import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<double> _scale;
  late Animation<double> _glow;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500));
    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
          parent: _ctrl, curve: const Interval(0, 0.5, curve: Curves.easeIn)),
    );
    _scale = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(
          parent: _ctrl,
          curve: const Interval(0, 0.6, curve: Curves.elasticOut)),
    );
    _glow = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
          parent: _ctrl,
          curve: const Interval(0.5, 1.0, curve: Curves.easeOut)),
    );
    _ctrl.forward();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(milliseconds: 2800));
    if (!mounted) return;
    final prefs = await SharedPreferences.getInstance();
    final onboardingDone = prefs.getBool('onboarding_done') ?? false;
    final nickname = prefs.getString('nickname') ?? '';
    if (!mounted) return;
    if (!onboardingDone) {
      Navigator.pushReplacementNamed(context, '/onboarding');
    } else if (nickname.isEmpty) {
      Navigator.pushReplacementNamed(context, '/registration');
    } else {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background radial glow
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _glow,
              builder: (_, __) => Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 0.8,
                    colors: [
                      AppColors.gold.withOpacity(0.12 * _glow.value),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Particle dots
          ...List.generate(12, (i) => _ParticleDot(index: i, animation: _glow)),
          // Logo
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (_, child) => FadeTransition(
                opacity: _fade,
                child: ScaleTransition(scale: _scale, child: child),
              ),
              child: Image.asset(
                'assets/images/splash/loader.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Bottom loading bar
          Positioned(
            bottom: 60,
            left: 80,
            right: 80,
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => LinearProgressIndicator(
                value: _ctrl.value,
                backgroundColor: AppColors.divider,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
                borderRadius: BorderRadius.circular(4),
                minHeight: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ParticleDot extends StatelessWidget {
  final int index;
  final Animation<double> animation;
  const _ParticleDot({required this.index, required this.animation});

  @override
  Widget build(BuildContext context) {
    final positions = [
      [0.1, 0.2],
      [0.9, 0.15],
      [0.05, 0.7],
      [0.95, 0.75],
      [0.2, 0.9],
      [0.8, 0.88],
      [0.15, 0.45],
      [0.85, 0.5],
      [0.5, 0.1],
      [0.5, 0.92],
      [0.35, 0.3],
      [0.65, 0.65],
    ];
    final pos = positions[index % positions.length];
    final size = (index % 3 + 1) * 3.0;
    return Positioned(
      left: MediaQuery.of(context).size.width * pos[0],
      top: MediaQuery.of(context).size.height * pos[1],
      child: AnimatedBuilder(
        animation: animation,
        builder: (_, __) => Opacity(
          opacity: animation.value * 0.5,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: AppColors.gold,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: AppColors.gold.withOpacity(0.5), blurRadius: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
