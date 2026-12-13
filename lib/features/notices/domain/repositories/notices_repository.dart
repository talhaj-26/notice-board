import '../entities/notices_feed.dart';
import '../entities/notice_filter.dart';

abstract interface class NoticesRepository {
  /// Applies the flags saved on previous runs before the first fetch.
  Future<void> hydrateReadFlags();

  Future<NoticesFeed> fetchNotices({NoticeFilter filter = NoticeFilter.all});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllRead();
}
