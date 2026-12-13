import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notices_feed.dart';
import 'notice_model.dart';

part 'notices_feed_model.freezed.dart';
part 'notices_feed_model.g.dart';

@freezed
sealed class NoticesFeedModel with _$NoticesFeedModel {
  const factory NoticesFeedModel({
    @JsonKey(name: 'server_time') required String serverTime,
    required List<NoticeModel> notices,
  }) = _NoticesFeedModel;

  factory NoticesFeedModel.fromJson(Map<String, dynamic> json) =>
      _$NoticesFeedModelFromJson(json);
}

extension NoticesFeedModelX on NoticesFeedModel {
  NoticesFeed toEntity() => NoticesFeed(
        serverTime: serverTime,
        notices: notices.map((model) => model.toEntity()).toList(),
      );
}
