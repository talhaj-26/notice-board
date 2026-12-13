/// Delays and timings for the mock backend.
abstract final class ApiTimings {
  /// Normal fake-network latency. Long enough to see the skeletons.
  static const normalDelay = Duration(milliseconds: 500);

  /// Slow mode used when the brief asks to verify skeletons for 5 seconds.
  static const slowDelay = Duration(seconds: 5);
}

/// Local storage keys.
abstract final class StorageKeys {
  static const readFlags = 'notices.read_flags';
}
