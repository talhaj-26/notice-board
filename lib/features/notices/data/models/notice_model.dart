import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

part 'notice_model.freezed.dart';
part 'notice_model.g.dart';

@freezed
sealed class NoticeModel with _$NoticeModel {
  const factory NoticeModel({
    required String id,
    required NoticeCategory category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
  }) = _NoticeModel;

  factory NoticeModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeModelFromJson(json);
}

extension NoticeModelX on NoticeModel {
  Notice toEntity() => Notice(
        id: id,
        category: category,
        titleEn: titleEn,
        titleBn: titleBn,
        bodyEn: bodyEn,
        bodyBn: bodyBn,
        publishedAt: publishedAt,
        isRead: isRead,
        attachmentUrl: attachmentUrl,
      );
}
