import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              _NavItem(
                  icon: Icons.local_offer_outlined,
                  activeIcon: Icons.local_offer,
                  imagePath: 'assets/images/nav/nav_promotions.png',
                  index: 0,
                  currentIndex: currentIndex,
                  onTap: onTap),
              _NavItem(
                  icon: Icons.calendar_today_outlined,
                  activeIcon: Icons.calendar_today,
                  imagePath: 'assets/images/nav/nav_booking.png',
                  index: 1,
                  currentIndex: currentIndex,
                  onTap: onTap),
              _NavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  imagePath: 'assets/images/nav/nav_home.png',
                  index: 2,
                  currentIndex: currentIndex,
                  onTap: onTap),
              _NavItem(
                  icon: Icons.qr_code_scanner_outlined,
                  activeIcon: Icons.qr_code_scanner,
                  imagePath: 'assets/images/nav/nav_qr.png',
                  index: 3,
                  currentIndex: currentIndex,
                  onTap: onTap),
              _NavItem(
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  imagePath: 'assets/images/nav/nav_profile.png',
                  index: 4,
                  currentIndex: currentIndex,
                  onTap: onTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String? imagePath;
  final int index;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.index,
    required this.currentIndex,
    required this.onTap,
    this.imagePath,
  });

  // ColorFilter matrix that replaces every pixel's colour with the target colour
  // while preserving its original alpha.
  ColorFilter _tint(Color c) => ColorFilter.matrix(<double>[
        0, 0, 0, 0, c.red.toDouble(),
        0, 0, 0, 0, c.green.toDouble(),
        0, 0, 0, 0, c.blue.toDouble(),
        0, 0, 0, 1, 0,
      ]);

  @override
  Widget build(BuildContext context) {
    final isActive = index == currentIndex;
    final color = isActive ? AppColors.gold : AppColors.textSecondary;

    Widget iconWidget;
    if (imagePath != null) {
      iconWidget = ColorFiltered(
        colorFilter: _tint(color),
        child: Image.asset(
          imagePath!,
          width: 24,
          height: 24,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Icon(
            isActive ? activeIcon : icon,
            color: color,
            size: 22,
          ),
        ),
      );
    } else {
      iconWidget = Icon(
        isActive ? activeIcon : icon,
        color: color,
        size: 22,
      );
    }

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: KeyedSubtree(
                key: ValueKey(isActive),
                child: iconWidget,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: isActive ? 4 : 0,
              height: isActive ? 4 : 0,
              decoration: const BoxDecoration(
                color: AppColors.gold,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

