import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/top_bar.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const TopBar(title: 'PRIVACY POLICY', showBack: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Terms & Privacy',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.gold),
            ),
            const SizedBox(height: 24),
            _buildSection('1. Data Collection',
                'We collect your nickname, selected avatar class, and app usage data strictly for improving your experience on the GoldenBezz platform. No real-world identity data is processed without your consent.'),
            _buildSection('2. App Usage Rules',
                'Users must respect club property and guidelines. Any abusive behavior via the booking system or session control will result in an immediate permanent ban.'),
            _buildSection('3. Payments & Booking',
                'Cancellations must be made within 24 hours. The cashback system applies only to in-house food, drinks, and extended pc time hours.'),
            _buildSection('4. Updates',
                'These terms might be updated occasionally. The GoldenBezz application stores data locally on your device.'),
            const SizedBox(height: 40),
            Center(
              child: Text('Version 1.0.0',
                  style: TextStyle(
                      color: AppColors.textSecondary.withOpacity(0.6))),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          Text(content,
              style: const TextStyle(
                  fontSize: 14, color: AppColors.textSecondary, height: 1.6)),
        ],
      ),
    );
  }
}
