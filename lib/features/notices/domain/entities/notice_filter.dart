enum NoticeFilter { all, unread }

extension NoticeFilterX on NoticeFilter {
  String get labelKey => switch (this) {
        NoticeFilter.all => 'all',
        NoticeFilter.unread => 'unread',
      };
}
