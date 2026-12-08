
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';
import '../providers/notice_notifier.dart';
import '../providers/notice_ui_state.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_skeleton.dart';

enum NoticeFilter { all, unread, exams, classes, general }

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
    final uiState = ref.watch(noticeProvider);

    final unreadCount = uiState.maybeWhen(
      success: (_, count, __) => count,
      orElse: () => 0,
    );

    final isSaving = uiState.maybeWhen(
      success: (_, __, saving) => saving,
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
              onPressed: isSaving ? null : _markAllRead,
              child: Text('notices.markAllRead'.tr()),
            ),
          IconButton(
            tooltip: 'notices.switchLanguage'.tr(),
            onPressed: _switchLanguage,
            icon: const Icon(Icons.translate_rounded),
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
                onRefresh: () => ref
                    .read(noticeProvider.notifier)
                    .fetchNotices(),
                child: uiState.when(
                  loading: () => ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: 5,
                    separatorBuilder: (_, __) =>
                    const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (_, __) => const NoticeSkeleton(),
                  ),
                  success: (notices, _, isSaving) =>
                      _buildNoticeList(notices, isSaving),
                  empty: () => _MessageState(
                    icon: Icons.campaign_outlined,
                    title: 'empty.title'.tr(),
                    body: 'empty.body'.tr(),
                  ),
                  error: (message) => _MessageState(
                    icon: Icons.warning_amber_rounded,
                    title: 'error.title'.tr(),
                    body: message.isNotEmpty
                        ? message
                        : 'error.body'.tr(),
                    actionLabel: 'error.retry'.tr(),
                    onAction: () => ref
                        .read(noticeProvider.notifier)
                        .fetchNotices(),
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

    return SizedBox(
      height: 58,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) =>
        const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final (filter, label) = filters[index];

          return ChoiceChip(
            label: Text(label),
            selected: _filter == filter,
            onSelected: (_) {
              setState(() => _filter = filter);
            },
          );
        },
      ),
    );
  }

  Widget _buildNoticeList(
      List<Notice> notices,
      bool isSaving,
      ) {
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

      return _MessageState(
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
      separatorBuilder: (_, __) =>
      const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final notice = filtered[index];

        return NoticeCard(
          notice: notice,
          expanded: _expandedId == notice.id,
          saving: isSaving,
          onTap: () => _toggleNotice(notice, isSaving),
        );
      },
    );
  }

  Future<void> _toggleNotice(
      Notice notice,
      bool isSaving,
      ) async {
    setState(() {
      _expandedId =
      _expandedId == notice.id ? null : notice.id;
    });

    if (notice.isRead || isSaving) return;

    await ref
        .read(noticeProvider.notifier)
        .markAsRead(notice.id);
  }

  Future<void> _markAllRead() async {
    await ref
        .read(noticeProvider.notifier)
        .markAllAsRead();
  }
}

class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.icon,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.55,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(
                      icon,
                      size: 32,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    body,
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (onAction != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    FilledButton(
                      onPressed: onAction,
                      child: Text(actionLabel!),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
