import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/top_bar.dart';
import '../../data/app_data.dart';
import '../../models/models.dart';
import '../../services/user_stats_service.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  // Map of achievementId → current progress value
  Map<String, int> _progress = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final map = <String, int>{};
    for (final a in AppData.achievements) {
      map[a.id] = await UserStatsService.instance.getProgressFor(a.type);
    }
    if (mounted) {
      setState(() {
        _progress = map;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const TopBar(title: 'GoldenBezz', showBack: true),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.gold))
          : RefreshIndicator(
              color: AppColors.gold,
              backgroundColor: AppColors.card,
              onRefresh: _loadProgress,
              child: ListView.separated(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                itemCount: AppData.achievements.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) {
                  final a = AppData.achievements[i];
                  final current = _progress[a.id] ?? 0;
                  return _AchievementCard(
                    achievement: a,
                    current: current,
                  );
                },
              ),
            ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final Achievement achievement;
  final int current;

  const _AchievementCard({
    required this.achievement,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    final isDone = achievement.type != AchievementType.manual &&
        current >= achievement.target;
    final isManual = achievement.type == AchievementType.manual;

    final progress = isManual
        ? 0.0
        : (current / achievement.target).clamp(0.0, 1.0).toDouble();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: isDone
            ? Border.all(color: AppColors.gold.withOpacity(0.5), width: 1.5)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row
          Row(
            children: [
              Text(achievement.icon,
                  style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  achievement.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: isDone
                        ? AppColors.gold
                        : AppColors.textPrimary,
                  ),
                ),
              ),
              if (isDone)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gold,
                    ),
                  ),
                ),
            ],
          ),

          // Progress section
          if (!isManual) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: AppColors.divider,
                valueColor: AlwaysStoppedAnimation<Color>(
                    isDone ? AppColors.gold : const Color(0xFF8B7B3A)),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              isDone
                  ? '${achievement.target} / ${achievement.target}'
                  : '$current / ${achievement.target}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ] else ...[
            const SizedBox(height: 6),
            const Text(
              'Tracked by staff',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

