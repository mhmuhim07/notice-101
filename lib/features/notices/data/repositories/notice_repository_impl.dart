import 'package:notice_101/features/notices/data/datasources/mock_notice_data_source.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this.dataSource});

  final MockNoticeDataSource dataSource;

  @override
  Future<List<Notice>> getNotices() async {
    return (await dataSource.fetchNotices())
        .map((model) => model.toEntity())
        .toList();
  }

  @override
  Future<void> markRead(String id) => dataSource.saveRead(id);

  @override
  Future<void> markAllRead(List<String> unreadIds) async {
    if (unreadIds.isEmpty) return;
    await dataSource.saveAllRead(unreadIds);
  }

  @override
  void failNextLoad() => dataSource.failNextLoad();

  @override
  void failNextSave() => dataSource.failNextSave();

  @override
  void returnEmptyList() => dataSource.returnEmptyList();
}
