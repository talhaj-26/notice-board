import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/count_format.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice_category.dart';
import '../../domain/entities/notice_filter.dart';

class NoticeFilters extends StatelessWidget {
  const NoticeFilters({
    super.key,
    required this.filter,
    required this.category,
    required this.unreadCount,
    required this.markingAll,
    required this.onFilterChanged,
    required this.onCategoryChanged,
    required this.onMarkAllRead,
  });

  final NoticeFilter filter;
  final NoticeCategory? category;
  final int unreadCount;
  final bool markingAll;
  final ValueChanged<NoticeFilter> onFilterChanged;
  final ValueChanged<NoticeCategory?> onCategoryChanged;
  final VoidCallback onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ChoiceChip(
              label: Text('all'.tr()),
              selected: filter == NoticeFilter.all,
              onSelected: (_) => onFilterChanged(NoticeFilter.all),
            ),
            const SizedBox(width: AppSpacing.sm),
            ChoiceChip(
              avatar: Badge(
                isLabelVisible: unreadCount > 0,
                label: Text(formatCount(context, unreadCount)),
                backgroundColor: colors.primary,
                textColor: colors.onPrimary,
                child: Icon(
                  Icons.markunread,
                  size: 18,
                  color: filter == NoticeFilter.unread
                      ? colors.onPrimary
                      : colors.onSurfaceVariant,
                ),
              ),
              label: Text('unread'.tr()),
              selected: filter == NoticeFilter.unread,
              onSelected: (_) => onFilterChanged(NoticeFilter.unread),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: unreadCount == 0 || markingAll ? null : onMarkAllRead,
              icon: markingAll
                  ? SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colors.primary,
                      ),
                    )
                  : const Icon(Icons.done_all, size: 18),
              label: Text('markAllReadShort'.tr()),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: Text('allCategories'.tr()),
                selected: category == null,
                onSelected: (_) => onCategoryChanged(null),
              ),
              const SizedBox(width: AppSpacing.sm),
              for (final value in NoticeCategory.values) ...[
                ChoiceChip(
                  label: Text(value.labelKey.tr()),
                  selected: category == value,
                  onSelected: (_) => onCategoryChanged(value),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
