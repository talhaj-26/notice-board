import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:product_engineer/core/debug/debug_settings.dart';
import 'package:product_engineer/core/network/mock_notices_adapter.dart';

Future<Map<String, dynamic>> _json(
  MockNoticesAdapter adapter,
  RequestOptions options,
) async {
  final body = await adapter.fetch(options, null, null);
  expect(body.statusCode, 200);
  return jsonDecode(utf8.decode((await body.stream.first)))
      as Map<String, dynamic>;
}

void main() {
  late MockNoticesAdapter adapter;

  setUp(() async {
    DebugSettings.instance.reset();
    adapter = MockNoticesAdapter(
      loadAsset: () => File('assets/data/notices.json').readAsString(),
    );
    await adapter.ensureLoaded();
  });

  tearDown(() => DebugSettings.instance.reset());

  test('feed contains 12 bilingual notices and 7 unread', () async {
    final data = await _json(adapter, RequestOptions(path: '/notices'));
    final notices = data['notices'] as List<dynamic>;
    final asset = jsonDecode(
      await File('assets/data/notices.json').readAsString(),
    ) as Map<String, dynamic>;

    expect(notices, hasLength(12));
    expect(notices.where((notice) => notice['is_read'] == false), hasLength(7));
    expect(notices.first['title_bn'], isNotEmpty);
    expect(data['server_time'], asset['server_time']);
  });

  test('empty feed switch returns no notices', () async {
    DebugSettings.instance.emptyFeed.value = true;

    final data = await _json(adapter, RequestOptions(path: '/notices'));

    expect(data['notices'], isEmpty);
  });

  test('one-shot fetch failure is consumed exactly once', () async {
    DebugSettings.instance.failNextFetch.value = true;

    expect(
      () => adapter.fetch(RequestOptions(path: '/notices'), null, null),
      throwsA(isA<MockServerException>()),
    );

    final data = await _json(adapter, RequestOptions(path: '/notices'));
    expect(data['notices'], isNotEmpty);
    expect(DebugSettings.instance.failNextFetch.value, isFalse);
  });

  test('unread filter returns only unread notices', () async {
    final data = await _json(
      adapter,
      RequestOptions(
        path: '/notices',
        queryParameters: const {'filter': 'unread'},
      ),
    );
    final notices = data['notices'] as List<dynamic>;

    expect(notices, hasLength(7));
    expect(notices.every((notice) => notice['is_read'] == false), isTrue);
  });

  test('marking one read is reflected in the next fetch', () async {
    await _json(
      adapter,
      RequestOptions(path: '/notices/n_001/read', method: 'POST'),
    );
    final data = await _json(adapter, RequestOptions(path: '/notices'));
    final notice = (data['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .firstWhere((item) => item['id'] == 'n_001');

    expect(notice['is_read'], isTrue);
    expect(adapter.currentFlags['n_001'], isTrue);
  });

  test('one-shot save failure is consumed exactly once', () async {
    DebugSettings.instance.failNextSave.value = true;

    expect(
      () => adapter.fetch(
        RequestOptions(path: '/notices/n_003/read', method: 'POST'),
        null,
        null,
      ),
      throwsA(isA<MockServerException>()),
    );

    final data = await _json(
      adapter,
      RequestOptions(path: '/notices/n_003/read', method: 'POST'),
    );
    expect(data['is_read'], isTrue);
    expect(DebugSettings.instance.failNextSave.value, isFalse);
  });

  test('offline switch produces a connection-style exception', () async {
    DebugSettings.instance.offline.value = true;

    expect(
      () => adapter.fetch(RequestOptions(path: '/notices'), null, null),
      throwsA(isA<MockConnectionException>()),
    );
  });
}
