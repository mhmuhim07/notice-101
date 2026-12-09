import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

part 'notice_ui_state.freezed.dart';

sealed class NoticeSaveFailure {
  const NoticeSaveFailure();
}

final class MarkReadFailed extends NoticeSaveFailure {
  const MarkReadFailed(this.noticeId);

  final String noticeId;
}

final class MarkAllReadFailed extends NoticeSaveFailure {
  const MarkAllReadFailed();
}

@freezed
class NoticeUiState with _$NoticeUiState {
  const factory NoticeUiState.loading() = _Loading;

  const factory NoticeUiState.success({
    required List<Notice> notices,
    required int unreadCount,
    @Default(false) bool isMarkingAll,
    NoticeSaveFailure? saveFailure,
  }) = _Success;

  const factory NoticeUiState.empty() = _Empty;

  const factory NoticeUiState.error() = _Error;
}
