import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';
import '../../domain/entities/notice_filter.dart';
import '../../domain/failures/notice_failure.dart';

part 'notices_state.freezed.dart';

@freezed
sealed class NoticesState with _$NoticesState {
  const factory NoticesState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter filter,
    NoticeCategory? category,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> pendingIds,
    @Default(false) bool isMarkingAll,
    PendingFailure? failure,
  }) = _NoticesState;
}

@freezed
sealed class PendingFailure with _$PendingFailure {
  const factory PendingFailure({
    required SaveOperation operation,
    String? noticeId,
    required int sequence,
  }) = _PendingFailure;
}
