import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';

class NoticeSkeleton extends StatelessWidget {
  const NoticeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Card(
      child: Padding(
        padding: AppSpacing.cardPadding,
        child: Row(
          children: [
            Container(
              width: AppSpacing.skeletonAvatarSize,
              height: AppSpacing.skeletonAvatarSize,
              decoration: BoxDecoration(
                color: base,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: AppSpacing.skeletonTitleHeight,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: base,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    height: AppSpacing.skeletonSubtitleHeight,
                    width: AppSpacing.skeletonSubtitleWidth,
                    decoration: BoxDecoration(
                      color: base,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
