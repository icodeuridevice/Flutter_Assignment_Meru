class SyncBackoff {
  const SyncBackoff({this.maxDelay = const Duration(minutes: 5)});

  final Duration maxDelay;
  static const maxFailedAttempts = 5;

  Duration delayFor(int failedAttempt) {
    final exponent = (failedAttempt - 1).clamp(0, 30);
    final seconds = 1 << exponent;
    final delay = Duration(seconds: seconds);
    return delay > maxDelay ? maxDelay : delay;
  }
}
