import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice_category.dart';
import '../../domain/entities/notice_filter.dart';
import '../../domain/failures/notice_failure.dart';
import 'notices_providers.dart';
import 'notices_state.dart';

part 'notices_controller.g.dart';

@riverpod
class NoticesController extends _$NoticesController {
  NoticesState? _lastGood;
  bool _refreshing = false;
  int _sequence = 0;

  @override
  Future<NoticesState> build() async {
    final repository = await ref.watch(noticesRepositoryProvider.future);
    final feed = await repository.fetchNotices();
    final initial = NoticesState(notices: feed.notices);
    _lastGood = initial;
    return initial;
  }

  // ------------------------------------------------------------------
  // Filters
  // ------------------------------------------------------------------

  void setFilter(NoticeFilter filter) => _patch((s) => s.copyWith(filter: filter));

  void setCategory(NoticeCategory? category) =>
      _patch((s) => s.copyWith(category: category));

  void clearFilters() => _patch(
        (s) => s.copyWith(filter: NoticeFilter.all, category: null),
      );

  // ------------------------------------------------------------------
  // Expansion + optimistic saves
  // ------------------------------------------------------------------

  void toggleExpanded(String id) {
    final current = state.value;
    if (current == null) return;

    if (current.expandedIds.contains(id)) {
      _patch((s) => s.copyWith(expandedIds: {...s.expandedIds}..remove(id)));
      return;
    }

    _patch((s) => s.copyWith(expandedIds: {...s.expandedIds, id}));
    final notice = current.notices.where((n) => n.id == id).firstOrNull;
    if (notice != null && !notice.isRead) {
      unawaited(markRead(id));
    }
  }

  Future<void> setRead(String id, bool read) => _saveRead(
        id,
        read: read,
        operation: read ? SaveOperation.markOne : SaveOperation.markUnread,
      );

  Future<void> markRead(String id) => setRead(id, true);

  Future<void> markUnread(String id) => _saveRead(
        id,
        read: false,
        operation: SaveOperation.markUnread,
      );

  Future<void> _saveRead(
    String id, {
    required bool read,
    required SaveOperation operation,
  }) async {
    final current = state.value;
    if (current == null ||
        current.pendingIds.contains(id) ||
        current.isMarkingAll) {
      return;
    }

    _patch((s) => s.copyWith(
          notices: [
            for (final notice in s.notices)
              notice.id == id ? notice.copyWith(isRead: read) : notice,
          ],
          pendingIds: {...s.pendingIds, id},
        ));

    try {
      final repository = await ref.read(noticesRepositoryProvider.future);
      if (read) {
        await repository.markAsRead(id);
      } else {
        await repository.markAsUnread(id);
      }
      _patch((s) => s.copyWith(pendingIds: {...s.pendingIds}..remove(id)));
    } catch (_) {
      _patch((s) => s.copyWith(
            notices: [
              for (final notice in s.notices)
                notice.id == id ? notice.copyWith(isRead: !read) : notice,
            ],
            pendingIds: {...s.pendingIds}..remove(id),
            failure: PendingFailure(
              operation: operation,
              noticeId: id,
              sequence: ++_sequence,
            ),
          ));
    }
  }

  Future<void> markAllRead() async {
    final current = state.value;
    if (current == null || current.isMarkingAll) return;
    final unreadIds = current.notices
        .where((notice) => !notice.isRead)
        .map((notice) => notice.id)
        .toList(growable: false);
    if (unreadIds.isEmpty) return;

    _patch((s) => s.copyWith(
          notices: [
            for (final notice in s.notices) notice.copyWith(isRead: true),
          ],
          isMarkingAll: true,
        ));

    try {
      final repository = await ref.read(noticesRepositoryProvider.future);
      await repository.markAllRead();
      _patch((s) => s.copyWith(isMarkingAll: false));
    } catch (_) {
      _patch((s) => s.copyWith(
            notices: [
              for (final notice in s.notices)
                unreadIds.contains(notice.id)
                    ? notice.copyWith(isRead: false)
                    : notice,
            ],
            isMarkingAll: false,
            failure: PendingFailure(
              operation: SaveOperation.markAll,
              sequence: ++_sequence,
            ),
          ));
    }
  }

  Future<void> retrySave() async {
    final failure = state.value?.failure;
    if (failure == null) return;
    _patch((s) => s.copyWith(failure: null));

    switch (failure.operation) {
      case SaveOperation.markOne:
      case SaveOperation.markUnread:
        final id = failure.noticeId;
        if (id != null) {
          await _saveRead(
            id,
            read: failure.operation == SaveOperation.markOne,
            operation: failure.operation,
          );
        }
      case SaveOperation.markAll:
        await markAllRead();
    }
  }

  // ------------------------------------------------------------------
  // Loading / refreshing
  // ------------------------------------------------------------------

  Future<void> refresh() async {
    if (_refreshing) return;
    _refreshing = true;
    final previous = _lastGood ?? const NoticesState(notices: []);
    state = const AsyncValue.loading();

    try {
      final repository = await ref.read(noticesRepositoryProvider.future);
      final feed = await repository.fetchNotices();
      final next = previous.copyWith(
        notices: feed.notices,
        failure: null,
        pendingIds: const {},
        isMarkingAll: false,
      );
      state = AsyncValue.data(next);
      _lastGood = next;
    } catch (_) {
      state = AsyncValue.error(const FetchFailure(), StackTrace.current);
    } finally {
      _refreshing = false;
    }
  }

  Future<void> retryFetch() => refresh();

  void _patch(NoticesState Function(NoticesState) update) {
    final current = state.value;
    if (current == null) return;
    final next = update(current);
    state = AsyncValue.data(next);
    _lastGood = next;
  }
}
