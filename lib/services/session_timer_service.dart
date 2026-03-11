import 'dart:async';
import 'package:flutter/foundation.dart';

/// Singleton that manages the active session countdown timer.
/// [secondsNotifier] holds the REMAINING seconds and counts DOWN to zero.
/// Any widget can listen to it for real-time updates.
class SessionTimerService {
  SessionTimerService._();
  static final SessionTimerService instance = SessionTimerService._();

  /// Remaining seconds in the current session (counts down to 0).
  final ValueNotifier<int> secondsNotifier = ValueNotifier<int>(0);

  Timer? _ticker;
  bool get isRunning => _ticker != null;

  // ── Controls ──────────────────────────────────────────────────────────────

  /// Start counting down. No-op if already running or no time remaining.
  void start() {
    if (isRunning) return;
    if (secondsNotifier.value <= 0) return;
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondsNotifier.value > 0) {
        secondsNotifier.value--;
      } else {
        stop(); // auto-stop when time runs out
      }
    });
  }

  /// Pause the timer without resetting remaining time.
  void stop() {
    _ticker?.cancel();
    _ticker = null;
  }

  /// Add [seconds] to the remaining session time.
  /// If the timer was running and had hit 0, this also resumes it.
  void addSeconds(int seconds) {
    secondsNotifier.value += seconds;
    // Resume automatically if it was running before time ran out.
    if (!isRunning) start();
  }

  /// Stop the timer and reset remaining time to zero.
  void reset() {
    stop();
    secondsNotifier.value = 0;
  }

  // ── Formatting ────────────────────────────────────────────────────────────

  /// Returns the current remaining time as "HH:MM:SS".
  String get formattedTime => _format(secondsNotifier.value);

  static String _format(int totalSeconds) {
    final s = totalSeconds < 0 ? 0 : totalSeconds;
    final h = s ~/ 3600;
    final m = (s % 3600) ~/ 60;
    final sec = s % 60;
    return '${h.toString().padLeft(2, '0')}:'
        '${m.toString().padLeft(2, '0')}:'
        '${sec.toString().padLeft(2, '0')}';
  }

  static String formatStatic(int totalSeconds) => _format(totalSeconds);
}
