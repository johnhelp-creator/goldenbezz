import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class UserStatsService {
  static UserStatsService? _instance;
  static UserStatsService get instance => _instance ??= UserStatsService._();
  UserStatsService._();

  static const _keyVisitCount = 'visit_count';
  static const _keyVisitDates = 'visit_dates';

  /// Called every time the user opens MyComputerScreen (= enters the club).
  Future<void> incrementVisit() async {
    final prefs = await SharedPreferences.getInstance();
    final count = (prefs.getInt(_keyVisitCount) ?? 0) + 1;
    await prefs.setInt(_keyVisitCount, count);

    final raw = prefs.getStringList(_keyVisitDates) ?? [];
    raw.add(DateTime.now().toIso8601String());
    await prefs.setStringList(_keyVisitDates, raw);
  }

  Future<int> getTotalVisits() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyVisitCount) ?? 0;
  }

  Future<List<DateTime>> getVisitDates() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_keyVisitDates) ?? [];
    return raw.map((s) => DateTime.parse(s)).toList();
  }

  Future<int> getVisitsThisMonth() async {
    final dates = await getVisitDates();
    final now = DateTime.now();
    return dates
        .where((d) => d.year == now.year && d.month == now.month)
        .length;
  }

  Future<int> getVisitsThisYear() async {
    final dates = await getVisitDates();
    final now = DateTime.now();
    return dates.where((d) => d.year == now.year).length;
  }

  /// Returns the longest streak of consecutive calendar days visited.
  Future<int> getMaxConsecutiveDays() async {
    final dates = await getVisitDates();
    if (dates.isEmpty) return 0;

    final uniqueDays = dates
        .map((d) => DateTime(d.year, d.month, d.day))
        .toSet()
        .toList()
      ..sort();

    int maxStreak = 1;
    int current = 1;
    for (int i = 1; i < uniqueDays.length; i++) {
      final diff = uniqueDays[i].difference(uniqueDays[i - 1]).inDays;
      if (diff == 1) {
        current++;
        if (current > maxStreak) maxStreak = current;
      } else if (diff > 1) {
        current = 1;
      }
    }
    return maxStreak;
  }

  /// Returns unique days visited in current calendar month.
  Future<int> getUniqueDaysThisMonth() async {
    final dates = await getVisitDates();
    final now = DateTime.now();
    return dates
        .where((d) => d.year == now.year && d.month == now.month)
        .map((d) => d.day)
        .toSet()
        .length;
  }

  /// Returns the progress value (how far the user is) for a given type.
  Future<int> getProgressFor(AchievementType type) async {
    switch (type) {
      case AchievementType.totalVisits:
        return getTotalVisits();
      case AchievementType.monthVisits:
        return getVisitsThisMonth();
      case AchievementType.yearVisits:
        return getVisitsThisYear();
      case AchievementType.consecutiveDays:
        return getMaxConsecutiveDays();
      case AchievementType.monthDays:
        return getUniqueDaysThisMonth();
      case AchievementType.manual:
        return 0;
    }
  }
}
