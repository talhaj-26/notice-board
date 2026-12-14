import 'package:flutter/foundation.dart';

/// Small, deterministic switches used to demo the loading, empty, error and
/// rollback states. They live in `core` so both the mock API (data layer)
/// and the demo sheet (presentation layer) can reach them without either
/// layer depending on the other.
class DebugSettings {
  DebugSettings._();

  static final instance = DebugSettings._();

  final ValueNotifier<bool> failNextFetch = ValueNotifier<bool>(false);
  final ValueNotifier<bool> failNextSave = ValueNotifier<bool>(false);
  final ValueNotifier<bool> slowNetwork = ValueNotifier<bool>(false);
  final ValueNotifier<bool> offline = ValueNotifier<bool>(false);
  final ValueNotifier<bool> emptyFeed = ValueNotifier<bool>(false);

  /// Consumes a one-shot fetch failure. Returns true exactly once after the
  /// switch has been turned on.
  bool consumeFetchFailure() {
    if (!failNextFetch.value) return false;
    failNextFetch.value = false;
    return true;
  }

  /// Consumes a one-shot save failure.
  bool consumeSaveFailure() {
    if (!failNextSave.value) return false;
    failNextSave.value = false;
    return true;
  }

  void reset() {
    failNextFetch.value = false;
    failNextSave.value = false;
    slowNetwork.value = false;
    offline.value = false;
    emptyFeed.value = false;
  }
}
