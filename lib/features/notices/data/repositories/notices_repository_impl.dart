import '../../../../core/network/mock_notices_adapter.dart';
import '../../../../core/storage/read_state_storage.dart';
import '../../domain/entities/notices_feed.dart';
import '../../domain/entities/notice_filter.dart';
import '../../domain/failures/notice_failure.dart';
import '../../domain/repositories/notices_repository.dart';
import '../datasources/notices_api.dart';
import '../models/notices_feed_model.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required this._api,
    required this._storage,
    required this._adapter,
  });

  final NoticesApi _api;
  final ReadStateStorage _storage;
  final MockNoticesAdapter _adapter;

  @override
  Future<void> hydrateReadFlags() async {
    await _storage.hydrate();
    await _adapter.applyReadFlags(_storage.snapshot);
  }

  @override
  Future<NoticesFeed> fetchNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    try {
      await hydrateReadFlags();
      final model = await _api.fetchNotices(filter: filter);
      return model.toEntity();
    } on NoticeFailure {
      rethrow;
    } catch (_) {
      throw const FetchFailure();
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _api.markAsRead(id);
      await _storage.save(id, true);
    } on NoticeFailure {
      rethrow;
    } catch (_) {
      throw const SaveFailure(operation: SaveOperation.markOne);
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _api.markAsUnread(id);
      await _storage.save(id, false);
    } on NoticeFailure {
      rethrow;
    } catch (_) {
      throw const SaveFailure(operation: SaveOperation.markUnread);
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final updated = await _api.markAllRead();
      await _storage.saveAll(_adapter.currentFlags);
      return updated;
    } on NoticeFailure {
      rethrow;
    } catch (_) {
      throw const SaveFailure(operation: SaveOperation.markAll);
    }
  }
}
