import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/top_bar.dart';
import '../../data/app_data.dart';
import '../../models/models.dart';
import '../menu/menu_screen.dart';
import '../games/games_screen.dart';
import '../about/about_screen.dart';
import '../achievements/achievements_screen.dart';
import '../booking/booking_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _pageCtrl = PageController();
  int _promoPage = 0;

  @override
  void initState() {
    super.initState();
    _autoScroll();
  }

  void _autoScroll() async {
    await Future.delayed(const Duration(seconds: 2));
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));
      if (!mounted) break;
      final next = (_promoPage + 1) % AppData.promotions.length;
      _pageCtrl.animateToPage(next,
          duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
    }
  }

  void _showPromoDetail(Promotion p) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(p.discount,
                    style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.background)),
              ),
              const SizedBox(width: 12),
              Expanded(
                  child: Text(p.title,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary))),
            ]),
            const SizedBox(height: 8),
            Text(p.subtitle,
                style: const TextStyle(
                    color: AppColors.gold,
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Text(p.description,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 14, height: 1.6)),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: TopBar(
        title: 'GoldenBezz',
        onInfoPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const AboutScreen())),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // "Open more information" golden button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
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
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const AboutScreen())),
                      borderRadius: BorderRadius.circular(14),
                      splashColor: Colors.white.withOpacity(0.1),
                      child: const Center(
                        child: Text(
                          'Open more information',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.background),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Promo Carousel — full width image banners
            SizedBox(
              height: 220,
              child: PageView.builder(
                controller: _pageCtrl,
                onPageChanged: (i) => setState(() => _promoPage = i),
                itemCount: AppData.promotions.length,
                itemBuilder: (_, i) {
                  final p = AppData.promotions[i];
                  return GestureDetector(
                    onTap: () => _showPromoDetail(p),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          color: AppColors.cardDark,
                          child: Image.asset(
                            p.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.gold.withValues(alpha: 0.35),
                                    AppColors.cardDark,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      p.discount,
                                      style: const TextStyle(
                                        fontSize: 52,
                                        fontWeight: FontWeight.w900,
                                        color: AppColors.gold,
                                      ),
                                    ),
                                    Text(
                                      p.subtitle,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            // Dots indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  AppData.promotions.length,
                  (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _promoPage == i
                              ? AppColors.gold
                              : AppColors.divider,
                          shape: BoxShape.circle,
                        ),
                      )),
            ),
            const SizedBox(height: 24),
            // Grid: Games, Menu, Club Reservation, Achievement
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.6,
                children: [
                  _GridTile(
                      imagePath: 'assets/images/home/btn_games.png',
                      label: 'Games',
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const GamesScreen()))),
                  _GridTile(
                      imagePath: 'assets/images/home/btn_menu.png',
                      label: 'Menu',
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const MenuScreen()))),
                  _GridTile(
                      imagePath: 'assets/images/home/btn_reservation.png',
                      label: 'Club reservation',
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const BookingListScreen()))),
                  _GridTile(
                      imagePath: 'assets/images/home/btn_achievement.png',
                      label: 'Achievement',
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AchievementsScreen()))),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _GridTile extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onTap;
  const _GridTile(
      {required this.imagePath, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider, width: 1),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(13),
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: AppColors.cardDark,
              child: Center(
                child: Text(label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
