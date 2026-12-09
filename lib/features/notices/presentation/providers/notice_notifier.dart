import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:notice_101/features/notices/domain/providers/notice_repository_provider.dart';

import 'notice_ui_state.dart';

part 'notice_notifier.g.dart';

@riverpod
class NoticeNotifier extends _$NoticeNotifier {
  late NoticeRepository _repository;
  final Set<String> _inFlightIds = {};

  @override
  NoticeUiState build() {
    _repository = ref.watch(noticeRepositoryProvider);
    _inFlightIds.clear();

    Future.microtask(fetchNotices);

    return const NoticeUiState.loading();
  }

  Future<void> fetchNotices() async {
    state = const NoticeUiState.loading();

    try {
      final notices = await _repository.getNotices();
      if (!ref.mounted) return;

      if (notices.isEmpty) {
        state = const NoticeUiState.empty();
        return;
      }

      _updateSuccessState(notices);
    } catch (_) {
      if (!ref.mounted) return;
      state = const NoticeUiState.error();
    }
  }

  Future<void> markAsRead(String id) async {
    if (_inFlightIds.contains(id)) return;

    final currentSuccess = _currentSuccess;
    if (currentSuccess == null) return;

    final target = currentSuccess.notices.where((n) => n.id == id).firstOrNull;
    if (target == null || target.isRead) return;

    _inFlightIds.add(id);

    final updatedNotices = currentSuccess.notices
        .map(
          (notice) => notice.id == id ? notice.copyWith(isRead: true) : notice,
        )
        .toList();

    _updateSuccessState(
      updatedNotices,
      isMarkingAll: currentSuccess.isMarkingAll,
    );

    try {
      await _repository.markRead(id);
      if (!ref.mounted) return;
    } catch (_) {
      if (!ref.mounted) return;
      final latestSuccess = _currentSuccess;
      if (latestSuccess != null) {
        final rolledBack = latestSuccess.notices
            .map(
              (notice) =>
                  notice.id == id ? notice.copyWith(isRead: false) : notice,
            )
            .toList();
        _updateSuccessState(
          rolledBack,
          isMarkingAll: latestSuccess.isMarkingAll,
          saveFailure: MarkReadFailed(id),
        );
      }
    } finally {
      _inFlightIds.remove(id);
    }
  }

  Future<void> markAllAsRead() async {
    final currentSuccess = _currentSuccess;
    if (currentSuccess == null || currentSuccess.isMarkingAll) return;

    final unreadIds = currentSuccess.notices
        .where((notice) => !notice.isRead)
        .map((notice) => notice.id)
        .toSet();
    if (unreadIds.isEmpty) return;

    final updatedNotices = currentSuccess.notices
        .map((notice) => notice.copyWith(isRead: true))
        .toList();

    _updateSuccessState(updatedNotices, isMarkingAll: true);

    try {
      await _repository.markAllRead(unreadIds.toList());
      if (!ref.mounted) return;
      final latestSuccess = _currentSuccess;
      if (latestSuccess != null) {
        _updateSuccessState(
          latestSuccess.notices,
          isMarkingAll: false,
          saveFailure: latestSuccess.saveFailure,
        );
      }
    } catch (_) {
      if (!ref.mounted) return;
      final latestSuccess = _currentSuccess;
      if (latestSuccess != null) {
        final rolledBack = latestSuccess.notices
            .map(
              (notice) => unreadIds.contains(notice.id)
                  ? notice.copyWith(isRead: false)
                  : notice,
            )
            .toList();
        _updateSuccessState(
          rolledBack,
          isMarkingAll: false,
          saveFailure: const MarkAllReadFailed(),
        );
      }
    }
  }

  void clearSaveFailure() {
    final currentSuccess = _currentSuccess;
    if (currentSuccess == null || currentSuccess.saveFailure == null) return;
    _updateSuccessState(
      currentSuccess.notices,
      isMarkingAll: currentSuccess.isMarkingAll,
    );
  }

  void failNextLoad() => _repository.failNextLoad();

  void failNextSave() => _repository.failNextSave();

  void returnEmptyList() => _repository.returnEmptyList();

  ({List<Notice> notices, bool isMarkingAll, NoticeSaveFailure? saveFailure})?
  get _currentSuccess => state.maybeWhen(
    success: (notices, _, isMarkingAll, saveFailure) => (
      notices: notices,
      isMarkingAll: isMarkingAll,
      saveFailure: saveFailure,
    ),
    orElse: () => null,
  );

  void _updateSuccessState(
    List<Notice> notices, {
    bool isMarkingAll = false,
    NoticeSaveFailure? saveFailure,
  }) {
    state = NoticeUiState.success(
      notices: notices,
      unreadCount: notices.where((notice) => !notice.isRead).length,
      isMarkingAll: isMarkingAll,
      saveFailure: saveFailure,
    );
  }
}
