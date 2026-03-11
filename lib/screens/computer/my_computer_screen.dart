import 'package:flutter/material.dart';
import '../../services/session_timer_service.dart';
import '../../services/user_balance_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/top_bar.dart';

class MyComputerScreen extends StatefulWidget {
  const MyComputerScreen({super.key});

  @override
  State<MyComputerScreen> createState() => _MyComputerScreenState();
}

class _MyComputerScreenState extends State<MyComputerScreen> {
  final _timer = SessionTimerService.instance;

  @override
  void initState() {
    super.initState();
    // Load the user's saved balance as the starting countdown value.
    final savedBalance = UserBalanceService.instance.balanceNotifier.value;
    _timer.secondsNotifier.value = savedBalance;
    _timer.start();
    _timer.secondsNotifier.addListener(_onTick);
  }

  @override
  void dispose() {
    _timer.secondsNotifier.removeListener(_onTick);
    // Save whatever time remains back to the user's balance.
    _timer.stop();
    UserBalanceService.instance.setBalance(_timer.secondsNotifier.value);
    super.dispose();
  }

  void _onTick() {
    if (mounted) setState(() {});
  }

  void _showCallAdminDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.divider)),
        title: const Text('Call Admin',
            style: TextStyle(
                color: AppColors.gold, fontWeight: FontWeight.w800)),
        content: const Text('An admin will be with you shortly.',
            style: TextStyle(color: AppColors.textPrimary)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK',
                  style: TextStyle(
                      color: AppColors.gold, fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }

  void _endSession() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.divider)),
        title: const Text('End Session',
            style: TextStyle(
                color: AppColors.gold, fontWeight: FontWeight.w800)),
        content: const Text(
            'Are you sure you want to end your session? Your remaining time will be saved for your next visit.',
            style: TextStyle(color: AppColors.textPrimary)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel',
                  style: TextStyle(color: AppColors.textSecondary))),
          TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // leave screen — dispose() saves balance
              },
              child: const Text('End Session',
                  style: TextStyle(
                      color: AppColors.gold, fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final seconds = _timer.secondsNotifier.value;
    final timeLabel = SessionTimerService.formatStatic(seconds);
    final running = _timer.isRunning;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const TopBar(title: 'GoldenBezz', showBack: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            // PC + timer card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('PC #1',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary)),
                  const SizedBox(height: 4),
                  Text('Time: $timeLabel',
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gold)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Add time buttons
            _ActionButton(
              label: '+30 min.',
              onTap: () => setState(() => _timer.addSeconds(30 * 60)),
            ),
            const SizedBox(height: 12),
            _ActionButton(
              label: '+ 1 hour',
              onTap: () => setState(() => _timer.addSeconds(60 * 60)),
            ),
            const SizedBox(height: 12),
            // Stop / Start toggle
            _ActionButton(
              label: running ? 'Stop Time' : 'Start Timer',
              color: running ? const Color(0xFF5C1A1A) : const Color(0xFF1A3A1A),
              textColor: AppColors.textPrimary,
              onTap: () => setState(() {
                if (running) {
                  _timer.stop();
                } else {
                  _timer.start();
                }
              }),
            ),
            const SizedBox(height: 12),
            _ActionButton(
              label: 'End Session',
              color: const Color(0xFF4A1212),
              textColor: AppColors.textPrimary,
              onTap: _endSession,
            ),
            const Spacer(),
            // Call Admin button — gold at bottom
            SizedBox(
              width: double.infinity,
              height: 56,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEFC45A), Color(0xFFD4A017)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gold.withOpacity(0.45),
                      blurRadius: 16,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    onTap: _showCallAdminDialog,
                    borderRadius: BorderRadius.circular(14),
                    splashColor: Colors.white.withOpacity(0.1),
                    child: const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.phone, size: 20, color: AppColors.background),
                          SizedBox(width: 8),
                          Text('Call Admin',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.background)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color? color;
  final Color? textColor;

  const _ActionButton({
    required this.label,
    required this.onTap,
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(
          color: color ?? AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
                color: textColor ?? AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 16),
          ),
        ),
      ),
    );
  }
}
