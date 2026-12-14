import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';

class SkeletonNoticeList extends StatefulWidget {
  const SkeletonNoticeList({super.key});

  @override
  State<SkeletonNoticeList> createState() => _SkeletonNoticeListState();
}

class _SkeletonNoticeListState extends State<SkeletonNoticeList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final shimmer = colors.surfaceContainerHighest;

    return FadeTransition(
      opacity: Tween<double>(begin: 0.45, end: 1).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      ),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        itemCount: 6,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
        itemBuilder: (_, _) => Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                CircleAvatar(radius: 14, backgroundColor: shimmer),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 14,
                        width: double.infinity,
                        decoration: _box(shimmer),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Container(
                        height: 10,
                        width: MediaQuery.sizeOf(context).width * 0.35,
                        decoration: _box(shimmer),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _box(Color color) => BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      );
}
