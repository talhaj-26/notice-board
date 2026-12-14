import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants.dart';
import '../debug/debug_settings.dart';

/// Thrown by the fake backend for a connection-style problem.
class MockConnectionException implements Exception {
  const MockConnectionException();
}

/// Thrown by the fake backend for the one-shot debug failure.
class MockServerException implements Exception {
  const MockServerException();
}

/// A Dio adapter that answers the four notice endpoints from a local JSON
/// asset. Read flags are kept in memory here and persisted by the repository.
class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({required this.loadAsset});

  /// Loads the bundled JSON so the adapter stays independent of Flutter's
  /// asset bundle API in tests.
  final Future<String> Function() loadAsset;

  List<Map<String, dynamic>>? _records;
  String _serverTime = '';
  final Map<String, bool> _readFlags = {};

  Future<void> ensureLoaded() async {
    if (_records != null) return;
    final decoded = jsonDecode(await loadAsset()) as Map<String, dynamic>;
    _serverTime = decoded['server_time'] as String? ?? '';
    final list = decoded['notices'] as List<dynamic>;
    _records = list
        .map((item) => Map<String, dynamic>.from(item as Map<String, dynamic>))
        .toList(growable: false);
    for (final record in _records!) {
      final id = record['id'] as String;
      _readFlags[id] = record['is_read'] == true;
    }
  }

  /// The full in-memory flag table (used to persist "mark all read").
  Map<String, bool> get currentFlags => Map.unmodifiable(_readFlags);

  /// Rehydrates the flags from local storage on every cold start.
  Future<void> applyReadFlags(Map<String, bool> flags) async {
    // The flag table only exists after the JSON has been parsed, so make
    // sure that happens before overriding anything.
    await ensureLoaded();
    for (final entry in flags.entries) {
      if (_readFlags.containsKey(entry.key)) {
        _readFlags[entry.key] = entry.value;
      }
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await ensureLoaded();

    final delay = DebugSettings.instance.slowNetwork.value
        ? ApiTimings.slowDelay
        : ApiTimings.normalDelay;
    await Future<void>.delayed(delay);

    if (DebugSettings.instance.offline.value) {
      throw const MockConnectionException();
    }

    final method = options.method.toUpperCase();
    final path = options.path;

    if (method == 'GET' && path == '/notices') {
      if (DebugSettings.instance.consumeFetchFailure()) {
        throw const MockServerException();
      }
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      final isEmpty = DebugSettings.instance.emptyFeed.value;
      final notices = isEmpty
          ? const <Map<String, dynamic>>[]
          : _records!
                .where((record) => !unreadOnly || !_isRead(record))
                .map(_visibleRecord)
                .toList(growable: false);
      return _ok({'server_time': _serverTime, 'notices': notices});
    }

    if (method == 'POST' &&
        path.startsWith('/notices/') &&
        path.endsWith('/read')) {
      _failSaveIfAsked();
      final id = path.split('/')[2];
      if (!_readFlags.containsKey(id)) return _notFound();
      _readFlags[id] = true;
      return _ok({'id': id, 'is_read': true});
    }

    if (method == 'POST' &&
        path.startsWith('/notices/') &&
        path.endsWith('/unread')) {
      _failSaveIfAsked();
      final id = path.split('/')[2];
      if (!_readFlags.containsKey(id)) return _notFound();
      _readFlags[id] = false;
      return _ok({'id': id, 'is_read': false});
    }

    if (method == 'POST' && path == '/notices/read-all') {
      _failSaveIfAsked();
      var updated = 0;
      for (final id in _readFlags.keys.toList(growable: false)) {
        if (_readFlags[id] == false) {
          _readFlags[id] = true;
          updated++;
        }
      }
      return _ok({'updated': updated});
    }

    return _notFound();
  }

  bool _isRead(Map<String, dynamic> record) =>
      _readFlags[record['id'] as String] ?? record['is_read'] == true;

  Map<String, dynamic> _visibleRecord(Map<String, dynamic> record) {
    final copy = Map<String, dynamic>.from(record);
    copy['is_read'] = _isRead(record);
    return copy;
  }

  void _failSaveIfAsked() {
    if (DebugSettings.instance.consumeSaveFailure()) {
      throw const MockServerException();
    }
  }

  ResponseBody _ok(Map<String, dynamic> payload) => ResponseBody.fromString(
    jsonEncode(payload),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  ResponseBody _notFound() => ResponseBody.fromString(
    jsonEncode({'message': 'not found'}),
    404,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}
