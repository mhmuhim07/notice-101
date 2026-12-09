import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';

@immutable
class NoticeThemeExtension extends ThemeExtension<NoticeThemeExtension> {
  const NoticeThemeExtension({
    required this.iconContainer,
    required this.emptyBadgeBackground,
    required this.errorBadgeBackground,
    required this.readOpacity,
  });

  final Color iconContainer;
  final Color emptyBadgeBackground;
  final Color errorBadgeBackground;
  final double readOpacity;

  static const light = NoticeThemeExtension(
    iconContainer: AppColors.softPrimary,
    emptyBadgeBackground: AppColors.softPrimary,
    errorBadgeBackground: Color(0x1EE5484D),
    readOpacity: 0.65,
  );

  static const dark = NoticeThemeExtension(
    iconContainer: AppColors.ink,
    emptyBadgeBackground: AppColors.ink,
    errorBadgeBackground: Color(0x33E5484D),
    readOpacity: 0.65,
  );

  @override
  NoticeThemeExtension copyWith({
    Color? iconContainer,
    Color? emptyBadgeBackground,
    Color? errorBadgeBackground,
    double? readOpacity,
  }) {
    return NoticeThemeExtension(
      iconContainer: iconContainer ?? this.iconContainer,
      emptyBadgeBackground: emptyBadgeBackground ?? this.emptyBadgeBackground,
      errorBadgeBackground: errorBadgeBackground ?? this.errorBadgeBackground,
      readOpacity: readOpacity ?? this.readOpacity,
    );
  }

  @override
  NoticeThemeExtension lerp(
    covariant ThemeExtension<NoticeThemeExtension>? other,
    double t,
  ) {
    if (other is! NoticeThemeExtension) return this;
    return NoticeThemeExtension(
      iconContainer: Color.lerp(iconContainer, other.iconContainer, t)!,
      emptyBadgeBackground: Color.lerp(
        emptyBadgeBackground,
        other.emptyBadgeBackground,
        t,
      )!,
      errorBadgeBackground: Color.lerp(
        errorBadgeBackground,
        other.errorBadgeBackground,
        t,
      )!,
      readOpacity: readOpacity + (other.readOpacity - readOpacity) * t,
    );
  }
}

abstract final class AppTheme {
  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final baseScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
      error: AppColors.danger,
    );
    final scheme = isLight
        ? baseScheme.copyWith(
            primary: AppColors.primary,
            onSurface: AppColors.ink,
          )
        : baseScheme;
    final scaffoldColor = isLight
        ? AppColors.lightBackground
        : AppColors.darkBackground;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffoldColor,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldColor,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      extensions: [
        isLight ? NoticeThemeExtension.light : NoticeThemeExtension.dark,
      ],
    );
  }
}
