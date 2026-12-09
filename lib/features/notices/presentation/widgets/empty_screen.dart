import 'package:flutter/material.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/app/theme/app_theme.dart';

class EmptyScreen extends StatelessWidget {
  const EmptyScreen({
    super.key,
    required this.title,
    required this.body,
    required this.icon,
  });
  final String title;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final noticeTheme =
        theme.extension<NoticeThemeExtension>() ??
        (theme.brightness == Brightness.light
            ? NoticeThemeExtension.light
            : NoticeThemeExtension.dark);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height:
              MediaQuery.sizeOf(context).height *
              AppSpacing.statePlaceholderHeightFactor,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: AppSpacing.stateAvatarRadius,
                    backgroundColor: noticeTheme.emptyBadgeBackground,
                    child: Icon(
                      icon,
                      size: AppSpacing.stateAvatarIconSize,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    body,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
