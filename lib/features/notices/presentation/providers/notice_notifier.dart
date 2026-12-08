
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:notice_101/features/notices/domain/providers/notice_repository_provider.dart';
import 'notice_ui_state.dart';

part 'notice_notifier.g.dart';

@riverpod
class NoticeNotifier extends _$NoticeNotifier {
  late NoticeRepository _repository;

  @override
  NoticeUiState build() {
    _repository = ref.watch(noticeRepositoryProvider);

    Future.microtask(fetchNotices);

    return const NoticeUiState.loading();
  }

  Future<void> fetchNotices() async {
    state = const NoticeUiState.loading();

    try {
      final notices = await _repository.getNotices();

      if (notices.isEmpty) {
        state = const NoticeUiState.empty();
        return;
      }

      _updateSuccessState(notices);
    } catch (e) {
      state = NoticeUiState.error(e.toString());
    }
  }

  Future<void> markAsRead(String id) async {
    final currentState = state;

    final notices = currentState.maybeWhen(
      success: (notices, _, __) => notices,
      orElse: () => null,
    );

    if (notices == null) return;

    final updatedNotices = notices.map((notice) {
      if (notice.id == id) {
        return notice.copyWith(isRead: true);
      }
      return notice;
    }).toList();

    _updateSuccessState(updatedNotices, isSaving: true);

    try {
      await _repository.markRead(id);
      _updateSuccessState(updatedNotices);
    } catch (_) {
      _updateSuccessState(notices);
      // The screen can display a localized error message.
    }
  }

  Future<void> markAllAsRead() async {
    final notices = state.maybeWhen(
      success: (notices, _, __) => notices,
      orElse: () => null,
    );

    if (notices == null) return;

    final updatedNotices = notices
        .map((notice) => notice.copyWith(isRead: true))
        .toList();

    _updateSuccessState(updatedNotices, isSaving: true);

    try {
      await _repository.markAllRead();
      _updateSuccessState(updatedNotices);
    } catch (_) {
      _updateSuccessState(notices);
    }
  }

  void _updateSuccessState(
      List<Notice> notices, {
        bool isSaving = false,
      }) {
    state = NoticeUiState.success(
      notices: notices,
      unreadCount: notices.where((notice) => !notice.isRead).length,
      isSaving: isSaving,
    );
  }
}
