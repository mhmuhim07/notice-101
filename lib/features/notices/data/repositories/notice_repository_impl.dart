import 'package:notice_101/features/notices/data/datasources/mock_notice_data_source.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this.dataSource});

  final MockNoticeDataSource dataSource;
  List<Notice> _cachedNotices = [];

  @override
  Future<List<Notice>> getNotices() async {
    _cachedNotices = (await dataSource.fetchNotices())
        .map((model) => model.toEntity())
        .toList();
    return _cachedNotices;
  }

  @override
  Future<void> markRead(String id) => dataSource.saveRead(id);

  @override
  Future<void> markAllRead() async {
    await dataSource.saveAllRead(
      _cachedNotices.map((notice) => notice.id).toList(),
    );
  }

  @override
  void failNextLoad() => dataSource.failNextLoad();

  @override
  void failNextSave() => dataSource.failNextSave();

  @override
  void returnEmptyList() => dataSource.returnEmptyList();
}
