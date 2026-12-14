import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('English and Bangla catalogues have the same keys', () {
    final english = jsonDecode(
      File('assets/lang/en.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final bangla = jsonDecode(
      File('assets/lang/bn.json').readAsStringSync(),
    ) as Map<String, dynamic>;

    expect(english.keys.toSet(), equals(bangla.keys.toSet()));
    expect(english['appTitle'], isNotEmpty);
    expect(bangla['appTitle'], isNotEmpty);
  });

  test('mock feed is valid JSON with 12 notices', () {
    final feed = jsonDecode(
      File('assets/data/notices.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final notices = feed['notices'] as List<dynamic>;

    expect(notices, hasLength(12));
    expect(
      notices.every(
        (notice) => notice['title_en'] != null && notice['title_bn'] != null,
      ),
      isTrue,
    );
  });
}
