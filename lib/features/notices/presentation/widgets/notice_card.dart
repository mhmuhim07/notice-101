import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/app/helper/open_link.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/app/theme/app_theme.dart';

import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.expanded,
    required this.onTap,
    super.key,
  });

  final Notice notice;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final noticeTheme =
        theme.extension<NoticeThemeExtension>() ??
        (theme.brightness == Brightness.light
            ? NoticeThemeExtension.light
            : NoticeThemeExtension.dark);
    final isBangla = context.locale.languageCode == 'bn';
    final title = isBangla ? notice.titleBn : notice.titleEn;
    final body = isBangla ? notice.bodyBn : notice.bodyEn;
    final category = 'category.${notice.category}'.tr();

    return Opacity(
      opacity: notice.isRead ? noticeTheme.readOpacity : 1.0,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          onTap: onTap,
          child: Padding(
            padding: AppSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: AppSpacing.noticeIconBoxSize,
                      height: AppSpacing.noticeIconBoxSize,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusMd,
                        ),
                        color: noticeTheme.iconContainer,
                      ),
                      child: Icon(
                        _iconFor(notice.category),
                        color: colorScheme.primary,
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
                                  ? FontWeight.w400
                                  : FontWeight.w700,
                              color: notice.isRead
                                  ? colorScheme.onSurfaceVariant
                                  : colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            '${notice.publishedAt.substring(0, 5)} · $category',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!notice.isRead)
                      Text(
                        'notices.new'.tr(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
                if (expanded) ...[
                  const SizedBox(height: AppSpacing.md),
                  Divider(color: colorScheme.outlineVariant),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    body,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: notice.isRead
                          ? colorScheme.onSurfaceVariant
                          : colorScheme.onSurface,
                    ),
                  ),
                  if (notice.link != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    GestureDetector(
                      onTap: () => openLink(notice.link),
                      child: Chip(
                        avatar: Icon(
                          Icons.attach_file,
                          size: AppSpacing.attachmentIconSize,
                          color: colorScheme.primary,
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
      ),
    );
  }

  IconData _iconFor(String category) => switch (category) {
    'exams' => Icons.campaign_outlined,
    'classes' => Icons.school_outlined,
    _ => Icons.notifications_none_rounded,
  };
}
