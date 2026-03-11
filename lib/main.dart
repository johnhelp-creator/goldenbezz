import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'services/user_balance_service.dart';
import 'theme/app_theme.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/registration/registration_screen.dart';
import 'screens/home/main_scaffold.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserBalanceService.instance.load(); // restore persisted balance
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const GoldenBezzApp());
}

class GoldenBezzApp extends StatelessWidget {
  const GoldenBezzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoldenBezz',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/registration': (_) => const RegistrationScreen(),
        '/home': (_) => const MainScaffold(),
      },
    );
  }
}
