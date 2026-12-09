import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/app/theme/app_colors.dart';
import 'package:notice_101/app/theme/app_spacing.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_notifier.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_ui_state.dart';
import 'package:notice_101/features/notices/presentation/widgets/empty_screen.dart';
import 'package:notice_101/features/notices/presentation/widgets/error_screen.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton.dart';

enum NoticeFilter { all, unread, exams, classes, general }

enum _DebugAction { failNextLoad, failNextSave, emptyNextLoad }

class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  NoticeFilter _filter = NoticeFilter.all;
  String? _expandedId;

  @override
  Widget build(BuildContext context) {
    ref.listen<NoticeSaveFailure?>(
      noticeProvider.select(
        (state) => state.maybeWhen(
          success: (_, _, _, failure) => failure,
          orElse: () => null,
        ),
      ),
      (_, failure) {
        if (failure == null) return;
        ref.read(noticeProvider.notifier).clearSaveFailure();
        _showSaveErrorSnackBar(failure);
      },
    );

    final uiState = ref.watch(noticeProvider);

    final unreadCount = uiState.maybeWhen(
      success: (_, count, _, _) => count,
      orElse: () => 0,
    );

    final isMarkingAll = uiState.maybeWhen(
      success: (_, _, markingAll, _) => markingAll,
      orElse: () => false,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'notices.title'.tr(),
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: isMarkingAll ? null : _markAllRead,
              child: Text('notices.markAllRead'.tr()),
            ),
          IconButton(
            tooltip: 'notices.switchLanguage'.tr(),
            onPressed: _switchLanguage,
            icon: const Icon(Icons.translate_rounded),
          ),
          if (kDebugMode)
            PopupMenuButton<_DebugAction>(
              tooltip: 'debug.title'.tr(),
              icon: const Icon(Icons.bug_report_outlined),
              onSelected: _onDebugAction,
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: _DebugAction.failNextLoad,
                  child: Text('debug.failNextLoad'.tr()),
                ),
                PopupMenuItem(
                  value: _DebugAction.failNextSave,
                  child: Text('debug.failNextSave'.tr()),
                ),
                PopupMenuItem(
                  value: _DebugAction.emptyNextLoad,
                  child: Text('debug.emptyList'.tr()),
                ),
              ],
            ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildFilters(unreadCount),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () =>
                    ref.read(noticeProvider.notifier).fetchNotices(),
                child: uiState.when(
                  loading: () => ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: 5,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (_, _) => const NoticeSkeleton(),
                  ),
                  success: (notices, _, _, _) => _buildNoticeList(notices),
                  empty: () => EmptyScreen(
                    icon: Icons.campaign_outlined,
                    title: 'empty.title'.tr(),
                    body: 'empty.body'.tr(),
                  ),
                  error: () => ErrorScreen(
                    title: 'error.title'.tr(),
                    body: 'error.body'.tr(),
                    actionLabel: 'error.retry'.tr(),
                    onAction: () =>
                        ref.read(noticeProvider.notifier).fetchNotices(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _switchLanguage() {
    final nextLocale = context.locale.languageCode == 'en'
        ? const Locale('bn')
        : const Locale('en');

    context.setLocale(nextLocale);
  }

  Widget _buildFilters(int unreadCount) {
    final filters = [
      (NoticeFilter.all, 'filters.all'.tr()),
      (NoticeFilter.unread, '${'filters.unread'.tr()} ($unreadCount)'),
      (NoticeFilter.exams, 'filters.exams'.tr()),
      (NoticeFilter.classes, 'filters.classes'.tr()),
      (NoticeFilter.general, 'filters.general'.tr()),
    ];
    bool isSelected(filter) => _filter == filter;
    return SizedBox(
      height: 58,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final (filter, label) = filters[index];

          return ChoiceChip(
            label: Text(label),
            labelStyle: TextStyle(
              color: isSelected(filter) ? Colors.white : Colors.grey,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            showCheckmark: false,
            selected: _filter == filter,
            selectedColor: AppColors.primary,
            onSelected: (_) {
              setState(() => _filter = filter);
            },
          );
        },
      ),
    );
  }

  Widget _buildNoticeList(List<Notice> notices) {
    final filtered = notices.where((notice) {
      switch (_filter) {
        case NoticeFilter.all:
          return true;
        case NoticeFilter.unread:
          return !notice.isRead;
        case NoticeFilter.exams:
          return notice.category == 'exams';
        case NoticeFilter.classes:
          return notice.category == 'classes';
        case NoticeFilter.general:
          return notice.category == 'general';
      }
    }).toList();

    if (filtered.isEmpty) {
      final unreadOnly = _filter == NoticeFilter.unread;

      return EmptyScreen(
        icon: Icons.done_all_rounded,
        title: unreadOnly
            ? 'empty.caughtUpTitle'.tr()
            : 'empty.categoryTitle'.tr(),
        body: unreadOnly
            ? 'empty.caughtUpBody'.tr()
            : 'empty.categoryBody'.tr(),
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      itemCount: filtered.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final notice = filtered[index];

        return NoticeCard(
          notice: notice,
          expanded: _expandedId == notice.id,
          onTap: () => _toggleNotice(notice),
        );
      },
    );
  }

  void _toggleNotice(Notice notice) {
    setState(() {
      _expandedId = _expandedId == notice.id ? null : notice.id;
    });

    if (!notice.isRead) {
      ref.read(noticeProvider.notifier).markAsRead(notice.id);
    }
  }

  Future<void> _markAllRead() async {
    await ref.read(noticeProvider.notifier).markAllAsRead();
  }

  void _onDebugAction(_DebugAction action) {
    final notifier = ref.read(noticeProvider.notifier);
    switch (action) {
      case _DebugAction.failNextLoad:
        notifier.failNextLoad();
      case _DebugAction.failNextSave:
        notifier.failNextSave();
      case _DebugAction.emptyNextLoad:
        notifier.returnEmptyList();
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('debug.done'.tr())));
  }

  void _showSaveErrorSnackBar(NoticeSaveFailure failure) {
    final (messageKey, onRetry) = switch (failure) {
      MarkReadFailed(:final noticeId) => (
        'save.markFailed',
        () {
          if (mounted) {
            ref.read(noticeProvider.notifier).markAsRead(noticeId);
          }
        },
      ),
      MarkAllReadFailed() => (
        'save.markAllFailed',
        () {
          if (mounted) {
            ref.read(noticeProvider.notifier).markAllAsRead();
          }
        },
      ),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(messageKey.tr()),
          action: SnackBarAction(label: 'save.retry'.tr(), onPressed: onRetry),
        ),
      );
  }
}
