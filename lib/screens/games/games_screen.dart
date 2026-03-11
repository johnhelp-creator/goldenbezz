import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/top_bar.dart';
import '../../data/app_data.dart';
import '../../models/models.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const TopBar(title: 'GoldenBezz', showBack: true),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: AppData.gameGenres.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) => _GenreCard(genre: AppData.gameGenres[i]),
      ),
    );
  }
}

class _GenreCard extends StatelessWidget {
  final GameGenre genre;
  const _GenreCard({required this.genre});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            genre.name,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            genre.playerCount,
            style: const TextStyle(fontSize: 13, color: AppColors.gold),
          ),
        ],
      ),
    );
  }
}
