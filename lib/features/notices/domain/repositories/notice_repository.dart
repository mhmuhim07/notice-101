import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';



abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices();
  Future<void> markRead(String id);
  Future<void> markAllRead();
  void failNextLoad();
  void failNextSave();
  void returnEmptyList();
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('noticeRepositoryProvider must be overridden in bootstrap.');
}
