import 'package:dio/dio.dart';

import '../../domain/entities/notice_filter.dart';
import '../models/notices_feed_model.dart';

/// Thin remote-data-source wrapper over Dio. The real transport is the
/// in-memory mock adapter injected into Dio by the provider.
class NoticesApi {
  const NoticesApi(this._dio);

  final Dio _dio;

  Future<NoticesFeedModel> fetchNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    final response = await _dio.get<dynamic>(
      '/notices',
      queryParameters: filter == NoticeFilter.unread
          ? <String, dynamic>{'filter': 'unread'}
          : null,
    );
    return NoticesFeedModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> markAsRead(String id) async {
    await _dio.post<dynamic>('/notices/$id/read');
  }

  Future<void> markAsUnread(String id) async {
    await _dio.post<dynamic>('/notices/$id/unread');
  }

  Future<int> markAllRead() async {
    final response = await _dio.post<dynamic>('/notices/read-all');
    return (response.data as Map<String, dynamic>)['updated'] as int;
  }
}
