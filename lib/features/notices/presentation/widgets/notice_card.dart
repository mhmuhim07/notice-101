import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.expanded,
    required this.saving,
    required this.onTap,
    super.key,
  });

  final Notice notice;
  final bool expanded;
  final bool saving;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isBangla = context.locale.languageCode == 'bn';
    final title = isBangla ? notice.titleBn : notice.titleEn;
    final body = isBangla ? notice.bodyBn : notice.bodyEn;
    final category = 'category.${notice.category}'.tr();

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: saving ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: theme.colorScheme.primaryContainer,
                    foregroundColor: theme.colorScheme.onPrimaryContainer,
                    child: Icon(_iconFor(notice.category)),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: notice.isRead ? FontWeight.w500 : FontWeight.w700,
                            color: notice.isRead ? theme.colorScheme.onSurfaceVariant : theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${notice.publishedAt.substring(0, 5)} · $category',
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  if (saving)
                    const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  else if (!notice.isRead)
                    Text(
                      'notices.new'.tr(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
              if (expanded) ...[
                const SizedBox(height: AppSpacing.md),
                Divider(color: theme.colorScheme.outlineVariant),
                const SizedBox(height: AppSpacing.sm),
                Text(body, style: theme.textTheme.bodyMedium),
                if (notice.link != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Chip(
                    avatar: const Icon(Icons.attach_file, size: 16),
                    label: Text('notices.attachment'.tr()),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconFor(String category) => switch (category) {
    'exams' => Icons.campaign_outlined,
    'classes' => Icons.school_outlined,
    _ => Icons.notifications_none_rounded,
  };
}
