import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:product_engineer/features/notices/domain/entities/notice.dart';
import 'package:product_engineer/features/notices/domain/entities/notice_category.dart';
import 'package:product_engineer/features/notices/domain/entities/notice_filter.dart';
import 'package:product_engineer/features/notices/domain/entities/notices_feed.dart';
import 'package:product_engineer/features/notices/domain/failures/notice_failure.dart';
import 'package:product_engineer/features/notices/domain/repositories/notices_repository.dart';
import 'package:product_engineer/features/notices/presentation/providers/notices_controller.dart';
import 'package:product_engineer/features/notices/presentation/providers/notices_providers.dart';

class _FakeRepository implements NoticesRepository {
  _FakeRepository(this.notices);

  List<Notice> notices;
  bool failNextSave = false;
  int markReadCalls = 0;
  int markAllCalls = 0;

  @override
  Future<void> hydrateReadFlags() async {}

  @override
  Future<NoticesFeed> fetchNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async => NoticesFeed(serverTime: '2026-12-12T09:00:00Z', notices: notices);

  @override
  Future<void> markAsRead(String id) async {
    markReadCalls++;
    if (failNextSave) {
      failNextSave = false;
      throw const SaveFailure(operation: SaveOperation.markOne);
    }
    notices = [
      for (final notice in notices)
        notice.id == id ? notice.copyWith(isRead: true) : notice,
    ];
  }

  @override
  Future<void> markAsUnread(String id) async {
    notices = [
      for (final notice in notices)
        notice.id == id ? notice.copyWith(isRead: false) : notice,
    ];
  }

  @override
  Future<int> markAllRead() async {
    markAllCalls++;
    if (failNextSave) {
      failNextSave = false;
      throw const SaveFailure(operation: SaveOperation.markAll);
    }
    var updated = 0;
    final next = <Notice>[];
    for (final notice in notices) {
      if (notice.isRead) {
        next.add(notice);
      } else {
        updated++;
        next.add(notice.copyWith(isRead: true));
      }
    }
    notices = next;
    return updated;
  }
}

Notice _notice(String id, {bool read = false}) => Notice(
  id: id,
  category: NoticeCategory.general,
  titleEn: 'Title $id',
  titleBn: 'শিরোনাম $id',
  bodyEn: 'Body $id',
  bodyBn: 'বিবরণ $id',
  publishedAt: '09:45:00',
  isRead: read,
);

Future<ProviderContainer> _container(_FakeRepository repository) async {
  final container = ProviderContainer.test(
    overrides: [noticesRepositoryProvider.overrideWith((ref) => repository)],
  );
  container.listen(noticesControllerProvider, (_, _) {});
  await container.read(noticesControllerProvider.future);
  return container;
}

void main() {
  test('marking read is optimistic and ignores a double tap', () async {
    final repository = _FakeRepository([_notice('a'), _notice('b')]);
    final container = await _container(repository);
    final notifier = container.read(noticesControllerProvider.notifier);

    final first = notifier.markRead('a');
    final state = container.read(noticesControllerProvider).value!;
    expect(state.notices.first.isRead, isTrue, reason: 'optimistic update');
    expect(state.pendingIds, contains('a'));

    await first;
    await notifier.markRead('a'); // already read: no-op
    expect(repository.markReadCalls, 1);
    expect(
      container.read(noticesControllerProvider).value!.pendingIds,
      isEmpty,
    );
  });

  test('a failed save rolls back and Retry completes it', () async {
    final repository = _FakeRepository([_notice('a')])..failNextSave = true;
    final container = await _container(repository);
    final notifier = container.read(noticesControllerProvider.notifier);

    await notifier.markRead('a');
    var state = container.read(noticesControllerProvider).value!;
    expect(state.notices.single.isRead, isFalse, reason: 'rolled back');
    expect(state.failure, isNotNull);
    expect(state.failure!.operation, SaveOperation.markOne);

    await notifier.retrySave();
    state = container.read(noticesControllerProvider).value!;
    expect(state.notices.single.isRead, isTrue);
    expect(state.failure, isNull);
    expect(repository.markReadCalls, 2);
  });

  test('mark all read rolls back every unread notice on failure', () async {
    final repository = _FakeRepository([
      _notice('a'),
      _notice('b', read: true),
      _notice('c'),
    ])..failNextSave = true;
    final container = await _container(repository);
    final notifier = container.read(noticesControllerProvider.notifier);

    await notifier.markAllRead();
    final state = container.read(noticesControllerProvider).value!;
    expect(
      state.notices
          .where((notice) => !notice.isRead)
          .map((notice) => notice.id),
      ['a', 'c'],
    );
    expect(state.failure!.operation, SaveOperation.markAll);
    expect(state.isMarkingAll, isFalse);
  });

  test('undo after a swipe waits for the pending save', () async {
    final repository = _FakeRepository([_notice('a')]);
    final container = await _container(repository);
    final notifier = container.read(noticesControllerProvider.notifier);

    final save = notifier.setRead('a', true);
    await notifier.undoRead('a', false);
    await save;

    expect(
      container.read(noticesControllerProvider).value!.notices.single.isRead,
      isFalse,
    );
    expect(repository.markReadCalls, 1);
  });

  test('refresh keeps the active filter and reloads the feed', () async {
    final repository = _FakeRepository([_notice('a'), _notice('b')]);
    final container = await _container(repository);
    final notifier = container.read(noticesControllerProvider.notifier);

    notifier.setFilter(NoticeFilter.unread);
    repository.notices = [_notice('a', read: true), _notice('b')];
    await notifier.refresh();

    final state = container.read(noticesControllerProvider).value!;
    expect(state.filter, NoticeFilter.unread);
    expect(state.notices, hasLength(2));
  });
}
