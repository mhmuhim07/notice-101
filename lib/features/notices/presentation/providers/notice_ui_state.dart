import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

part 'notice_ui_state.freezed.dart';

@freezed
class NoticeUiState with _$NoticeUiState {
  const factory NoticeUiState.loading() = _Loading;

  const factory NoticeUiState.success({
    required List<Notice> notices,
    required int unreadCount,
    required bool isSaving,
  }) = _Success;

  const factory NoticeUiState.empty() = _Empty;

  const factory NoticeUiState.error(String message) = _Error;
}
