import 'package:notice_101/features/notices/domain/entities/notice.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices();
  Future<void> markRead(String id);
  Future<void> markAllRead(List<String> unreadIds);
  void failNextLoad();
  void failNextSave();
  void returnEmptyList();
}
