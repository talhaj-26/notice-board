import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/debug/debug_settings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../providers/notices_controller.dart';

class DebugSheet extends ConsumerWidget {
  const DebugSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = DebugSettings.instance;
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bug_report, color: colors.primary),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'debugTools'.tr(),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'debugIntro'.tr(),
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.md),
            _Switch(
              notifier: settings.failNextFetch,
              title: 'failNextFetch'.tr(),
              subtitle: 'failNextFetchSub'.tr(),
            ),
            _Switch(
              notifier: settings.failNextSave,
              title: 'failNextSave'.tr(),
              subtitle: 'failNextSaveSub'.tr(),
            ),
            _Switch(
              notifier: settings.slowNetwork,
              title: 'slowNetwork'.tr(),
              subtitle: 'slowNetworkSub'.tr(),
            ),
            _Switch(
              notifier: settings.offline,
              title: 'offlineMode'.tr(),
              subtitle: 'offlineModeSub'.tr(),
            ),
            _Switch(
              notifier: settings.emptyFeed,
              title: 'emptyFeed'.tr(),
              subtitle: 'emptyFeedSub'.tr(),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: settings.reset,
                    icon: const Icon(Icons.restart_alt),
                    label: Text('reset'.tr()),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      unawaited(
                        ref.read(noticesControllerProvider.notifier).refresh(),
                      );
                    },
                    icon: const Icon(Icons.refresh),
                    label: Text('reloadNotices'.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Switch extends StatelessWidget {
  const _Switch({
    required this.notifier,
    required this.title,
    required this.subtitle,
  });

  final ValueNotifier<bool> notifier;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: notifier,
      builder: (context, value, _) => SwitchListTile(
        value: value,
        title: Text(title),
        subtitle: Text(subtitle),
        onChanged: (next) => notifier.value = next,
      ),
    );
  }
}
