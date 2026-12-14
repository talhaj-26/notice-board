import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/network/mock_notices_adapter.dart';
import '../../../../core/storage/read_state_storage.dart';
import '../../data/datasources/notices_api.dart';
import '../../data/repositories/notices_repository_impl.dart';
import '../../domain/repositories/notices_repository.dart';

part 'notices_providers.g.dart';

@riverpod
Future<SharedPreferences> sharedPreferences(Ref ref) =>
    SharedPreferences.getInstance();

@riverpod
Future<ReadStateStorage> readStateStorage(Ref ref) async {
  final preferences = await ref.watch(sharedPreferencesProvider.future);
  final storage = ReadStateStorage(preferences);
  await storage.hydrate();
  return storage;
}

/// The only place where presentation wires the data layer together.
@riverpod
Future<NoticesRepository> noticesRepository(Ref ref) async {
  final storage = await ref.watch(readStateStorageProvider.future);
  final adapter = MockNoticesAdapter(
    loadAsset: () => rootBundle.loadString('assets/data/notices.json'),
  );
  final dio = Dio()..httpClientAdapter = adapter;

  return NoticesRepositoryImpl(
    api: NoticesApi(dio),
    storage: storage,
    adapter: adapter,
  );
}
