import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.pending,
    required this.onTap,
  });

  final Notice notice;
  final bool expanded;
  final bool pending;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isBangla = context.locale.languageCode == 'bn';
    final title = isBangla ? notice.titleBn : notice.titleEn;
    final body = isBangla ? notice.bodyBn : notice.bodyEn;
    final unread = !notice.isRead;

    return Card(
      elevation: expanded
          ? AppElevation.opened
          : unread
          ? AppElevation.unread
          : AppElevation.resting,
      surfaceTintColor: unread ? colors.primary.withValues(alpha: 0.08) : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ReadMarker(unread: unread),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style:
                                (unread
                                        ? theme.textTheme.titleMedium
                                        : theme.textTheme.bodyLarge)
                                    ?.copyWith(
                                      fontWeight: unread
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: unread
                                          ? colors.onSurface
                                          : colors.onSurface.withValues(
                                              alpha: 0.65,
                                            ),
                                    ),
                          ),
                        ),
                        if (unread) const _NewBadge(),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Icon(
                          Icons.label_outline,
                          size: 14,
                          color: colors.onSurfaceVariant,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          notice.category.labelKey.tr(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          '•',
                          style: TextStyle(color: colors.onSurfaceVariant),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          'publishedAt'.tr(args: [notice.publishedAt]),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: expanded
                          ? Padding(
                              padding: const EdgeInsets.only(
                                top: AppSpacing.md,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    body,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: colors.onSurface.withValues(
                                        alpha: 0.9,
                                      ),
                                      height: 1.45,
                                    ),
                                  ),
                                  if (notice.attachmentUrl != null)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        top: AppSpacing.md,
                                      ),
                                      child: Chip(
                                        avatar: Icon(
                                          Icons.attachment,
                                          size: 16,
                                          color: colors.primary,
                                        ),
                                        label: Text('attachment'.tr()),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                    ),
                                ],
                              ),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              pending
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colors.primary,
                      ),
                    )
                  : Icon(
                      expanded ? Icons.expand_less : Icons.expand_more,
                      color: colors.onSurfaceVariant,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReadMarker extends StatelessWidget {
  const _ReadMarker({required this.unread});

  final bool unread;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: unread ? colors.primary : colors.surfaceContainerHighest,
        border: unread ? null : Border.all(color: colors.outlineVariant),
      ),
      child: Icon(
        unread ? Icons.circle : Icons.check,
        size: unread ? 10 : 16,
        color: unread ? colors.onPrimary : colors.onSurfaceVariant,
      ),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        'newBadge'.tr(),
        style: themeLabel(colors.onPrimaryContainer),
      ),
    );
  }

  TextStyle themeLabel(Color color) => TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.6,
    color: color,
  );
}
