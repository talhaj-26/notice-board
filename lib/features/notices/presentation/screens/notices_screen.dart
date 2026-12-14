import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/l10n/count_format.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_filter.dart';
import '../providers/notices_controller.dart';
import '../providers/notices_state.dart';
import '../widgets/debug_sheet.dart';
import '../widgets/empty_notices_view.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filters.dart';
import '../widgets/notices_error_view.dart';
import '../widgets/skeleton_notice_list.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(noticesControllerProvider);
    final notifier = ref.read(noticesControllerProvider.notifier);
    final themeMode = ref.watch(themeModeControllerProvider);
    final unreadCount =
        asyncState.value?.notices.where((notice) => !notice.isRead).length ?? 0;
    final unreadLabel = formatCount(context, unreadCount);

    ref.listen(noticesControllerProvider, (previous, next) {
      final failure = next.value?.failure;
      if (failure == null) return;
      if (previous?.value?.failure?.sequence == failure.sequence) return;
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('saveFailed'.tr()),
            action: SnackBarAction(
              label: 'saveFailedAction'.tr(),
              onPressed: () => unawaited(notifier.retrySave()),
            ),
          ),
        );
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('notices'.tr()),
        actions: [
          IconButton(
            tooltip: 'unreadBadge'.tr(args: [unreadLabel]),
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text(unreadLabel),
              child: const Icon(Icons.notifications_none),
            ),
            onPressed: () => notifier.setFilter(NoticeFilter.unread),
          ),
          IconButton(
            tooltip: 'language'.tr(),
            icon: const Icon(Icons.translate),
            onPressed: () {
              final next = context.locale.languageCode == 'bn'
                  ? const Locale('en')
                  : const Locale('bn');
              context.setLocale(next);
            },
          ),
          IconButton(
            tooltip: 'theme'.tr(),
            icon: Icon(switch (themeMode) {
              ThemeMode.system => Icons.brightness_auto_outlined,
              ThemeMode.light => Icons.light_mode_outlined,
              ThemeMode.dark => Icons.dark_mode_outlined,
            }),
            onPressed: () =>
                ref.read(themeModeControllerProvider.notifier).cycle(),
          ),
          IconButton(
            tooltip: 'debugTools'.tr(),
            icon: const Icon(Icons.bug_report_outlined),
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              builder: (_) => const DebugSheet(),
            ),
          ),
        ],
      ),
      body: asyncState.when(
        loading: () => const SkeletonNoticeList(),
        error: (_, _) =>
            NoticesErrorView(onRetry: () => unawaited(notifier.retryFetch())),
        data: (state) => _NoticeList(state: state),
      ),
    );
  }
}

class _NoticeList extends ConsumerWidget {
  const _NoticeList({required this.state});

  final NoticesState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(noticesControllerProvider.notifier);
    final visible = state.notices
        .where((notice) {
          if (state.filter == NoticeFilter.unread && notice.isRead) {
            return false;
          }
          if (state.category != null && notice.category != state.category) {
            return false;
          }
          return true;
        })
        .toList(growable: false);

    final unreadCount = state.notices.where((n) => !n.isRead).length;
    final hasFilters =
        state.filter != NoticeFilter.all || state.category != null;

    return RefreshIndicator(
      onRefresh: notifier.refresh,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: NoticeFilters(
              filter: state.filter,
              category: state.category,
              unreadCount: unreadCount,
              markingAll: state.isMarkingAll,
              onFilterChanged: notifier.setFilter,
              onCategoryChanged: notifier.setCategory,
              onMarkAllRead: () => unawaited(notifier.markAllRead()),
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      SizedBox(
                        height: 420,
                        child: EmptyNoticesView(
                          titleKey: state.filter == NoticeFilter.unread
                              ? 'emptyUnreadTitle'
                              : hasFilters
                              ? 'emptyFilteredTitle'
                              : 'emptyAllTitle',
                          bodyKey: state.filter == NoticeFilter.unread
                              ? 'emptyUnreadBody'
                              : hasFilters
                              ? 'emptyFilteredBody'
                              : 'emptyAllBody',
                          onClearFilters: hasFilters
                              ? notifier.clearFilters
                              : null,
                        ),
                      ),
                    ],
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.sm,
                      AppSpacing.lg,
                      AppSpacing.xl,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) =>
                        _SwipeableNotice(notice: visible[index], state: state),
                  ),
          ),
        ],
      ),
    );
  }
}

class _SwipeableNotice extends ConsumerWidget {
  const _SwipeableNotice({required this.notice, required this.state});

  final Notice notice;
  final NoticesState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(noticesControllerProvider.notifier);
    final colors = Theme.of(context).colorScheme;
    final pending = state.pendingIds.contains(notice.id);
    final read = notice.isRead;

    return Dismissible(
      key: ValueKey('${notice.id}-$read-$pending'),
      direction: read
          ? DismissDirection.endToStart
          : DismissDirection.startToEnd,
      background: Container(
        alignment: read ? Alignment.centerRight : Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        decoration: BoxDecoration(
          color: read
              ? colors.surfaceContainerHighest
              : colors.primaryContainer,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Icon(
          read ? Icons.markunread : Icons.done_all,
          color: read ? colors.onSurfaceVariant : colors.onPrimaryContainer,
        ),
      ),
      onDismissed: (_) {
        final target = !read;
        unawaited(notifier.setRead(notice.id, target));
        final messenger = ScaffoldMessenger.of(context);
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text((target ? 'markedRead' : 'markedUnread').tr()),
              action: SnackBarAction(
                label: 'undo'.tr(),
                onPressed: () => unawaited(notifier.undoRead(notice.id, read)),
              ),
            ),
          );
      },
      child: NoticeCard(
        notice: notice,
        expanded: state.expandedIds.contains(notice.id),
        pending: pending,
        onTap: () => notifier.toggleExpanded(notice.id),
      ),
    );
  }
}
