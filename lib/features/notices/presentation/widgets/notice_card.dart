import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app/helper/open_link.dart';
import 'package:notice_101/app/theme/app_colors.dart';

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
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.softPrimary,
                    ),
                    child: Icon(
                      _iconFor(notice.category),
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: notice.isRead
                                ? FontWeight.w700
                                : FontWeight.w700,
                            color: notice.isRead
                                ? AppColors.titleColor
                                : AppColors.titleColor2,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${notice.publishedAt.substring(0, 5)} · $category',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.subTitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (saving)
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  else if (!notice.isRead)
                    Text(
                      'New',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
              if (expanded) ...[
                const SizedBox(height: AppSpacing.md),
                Divider(color: theme.colorScheme.outlineVariant),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.bodyColor,
                  ),
                ),
                if (notice.link != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  GestureDetector(
                    onTap: () => openLink(notice.link),
                    child: Chip(
                      avatar: const Icon(
                        Icons.attach_file,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      label: Text('notices.attachment'.tr()),
                      visualDensity: VisualDensity.compact,
                    ),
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
