import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:notice_101/app/helper/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/models/notice_model.dart';

class MockNoticeDataSource {
  MockNoticeDataSource({required this.localStorage});

  final NoticeLocalStorage localStorage;
  bool _failLoad = false;
  bool _failSave = false;
  bool _emptyNextLoad = false;

  void failNextLoad() => _failLoad = true;
  void failNextSave() => _failSave = true;
  void returnEmptyList() => _emptyNextLoad = true;

  Future<List<NoticeModel>> fetchNotices() async {
    await Future<void>.delayed(const Duration(seconds: 5));

    if (_failLoad) {
      _failLoad = false;
      throw Exception('Mock load failure');
    }
    if (_emptyNextLoad) {
      _emptyNextLoad = false;
      return [];
    }

    final raw = await rootBundle.loadString('assets/mock/notices.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final items = (decoded['notices'] as List<dynamic>)
        .map((item) => NoticeModel.fromJson(item as Map<String, dynamic>))
        .toList();

    final readIds = localStorage.getReadIds();
    return items
        .map(
          (item) =>
              item.copyWith(isRead: item.isRead || readIds.contains(item.id)),
        )
        .toList();
  }

  Future<void> saveRead(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (_failSave) {
      _failSave = false;
      throw Exception('Mock save failure');
    }
    await localStorage.addReadId(id);
  }

  Future<void> saveAllRead(List<String> idsToRead) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (_failSave) {
      _failSave = false;
      throw Exception('Mock save failure');
    }
    await localStorage.addAllReadIds(idsToRead);
  }
}
