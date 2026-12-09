import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;

  static const radiusSm = 8.0;
  static const radiusMd = 12.0;
  static const radiusLg = 16.0;
  static const radiusPill = 20.0;

  static const filterBarHeight = 58.0;
  static const noticeIconBoxSize = 40.0;
  static const skeletonAvatarSize = 44.0;
  static const skeletonTitleHeight = 13.0;
  static const skeletonSubtitleHeight = 10.0;
  static const skeletonSubtitleWidth = 130.0;
  static const attachmentIconSize = 16.0;
  static const stateAvatarRadius = 50.0;
  static const stateAvatarIconSize = 35.0;
  static const statePlaceholderHeightFactor = 0.55;

  static const cardPadding = EdgeInsets.all(md);
  static const filterBarPadding = EdgeInsets.symmetric(
    horizontal: md,
    vertical: sm,
  );
  static const noticeListPadding = EdgeInsets.fromLTRB(md, sm, md, xl);
}
