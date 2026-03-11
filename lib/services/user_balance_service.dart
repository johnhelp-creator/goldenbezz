import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores the user's purchased/available time balance.
/// This is NOT a countdown — it represents how much time the user has
/// available to start a new session. Displayed on the Profile screen.
class UserBalanceService {
  UserBalanceService._();
  static final UserBalanceService instance = UserBalanceService._();

  static const _key = 'user_time_balance_seconds';

  /// Available time in seconds. Does not tick down on its own.
  final ValueNotifier<int> balanceNotifier = ValueNotifier<int>(0);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    balanceNotifier.value = prefs.getInt(_key) ?? 0;
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key, balanceNotifier.value);
  }

  /// Add [seconds] to the balance (e.g. when time is purchased).
  Future<void> addSeconds(int seconds) async {
    balanceNotifier.value += seconds;
    await _save();
  }

  /// Overwrite the balance with a specific value.
  Future<void> setBalance(int seconds) async {
    balanceNotifier.value = seconds;
    await _save();
  }

  static String format(int totalSeconds) {
    final s = totalSeconds < 0 ? 0 : totalSeconds;
    final h = s ~/ 3600;
    final m = (s % 3600) ~/ 60;
    final sec = s % 60;
    return '${h.toString().padLeft(2, '0')}:'
        '${m.toString().padLeft(2, '0')}:'
        '${sec.toString().padLeft(2, '0')}';
  }
}
