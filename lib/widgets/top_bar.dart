import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final VoidCallback? onInfoPressed;
  final List<Widget>? actions;

  const TopBar({
    super.key,
    required this.title,
    this.showBack = false,
    this.onInfoPressed,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    // Parse "GoldenBezz" → "Golden" gold + "Bezz" white
    // For any other title, just show it in gold
    Widget titleWidget;
    if (title == 'GoldenBezz') {
      titleWidget = RichText(
        text: const TextSpan(
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          children: [
            TextSpan(text: 'Golden', style: TextStyle(color: AppColors.gold)),
            TextSpan(
                text: 'Bezz', style: TextStyle(color: AppColors.textPrimary)),
          ],
        ),
      );
    } else {
      titleWidget = RichText(
        text: TextSpan(
          style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary),
          children: [TextSpan(text: title)],
        ),
      );
    }

    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios,
                  color: AppColors.gold, size: 20),
              onPressed: () => Navigator.pop(context),
            )
          : onInfoPressed != null
              ? IconButton(
                  icon: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'i',
                        style: TextStyle(
                          color: AppColors.background,
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  onPressed: onInfoPressed,
                )
              : null,
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: titleWidget,
      actions: actions,
    );
  }
}
