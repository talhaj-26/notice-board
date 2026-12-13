import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';

/// Persists just the read flags. The rest of the feed is fictional mock data
/// and is intentionally never written to disk.
class ReadStateStorage {
  ReadStateStorage(this._preferences);

  final SharedPreferences _preferences;
  final ValueNotifier<Map<String, bool>> _flags = ValueNotifier(
    const <String, bool>{},
  );

  Map<String, bool> get snapshot => Map.unmodifiable(_flags.value);

  Future<void> hydrate() async {
    final raw = _preferences.getString(StorageKeys.readFlags);
    if (raw == null || raw.isEmpty) {
      _flags.value = const {};
      return;
    }
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    _flags.value = decoded.map(
      (key, value) => MapEntry(key, value == true || value == 'true'),
    );
  }

  Future<void> save(String id, bool isRead) async {
    final next = Map<String, bool>.from(_flags.value)..[id] = isRead;
    await _persist(next);
  }

  Future<void> saveAll(Map<String, bool> values) async {
    final next = Map<String, bool>.from(_flags.value)..addAll(values);
    await _persist(next);
  }

  Future<void> clear() async {
    _flags.value = const {};
    await _preferences.remove(StorageKeys.readFlags);
  }

  Future<void> _persist(Map<String, bool> next) async {
    _flags.value = Map.unmodifiable(next);
    await _preferences.setString(StorageKeys.readFlags, jsonEncode(next));
  }
}
