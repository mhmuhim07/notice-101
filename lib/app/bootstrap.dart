import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/app/helper/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_data_source.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/providers/notice_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';



Future<List<Override>> buildAppOverrides() async {
  final preferences = await SharedPreferences.getInstance();
  final localStorage = NoticeLocalStorage(preferences: preferences);
  final dataSource = MockNoticeDataSource(localStorage: localStorage);

  return [
    noticeRepositoryProvider.overrideWithValue(
      NoticeRepositoryImpl(dataSource: dataSource),
    ),
  ];
}
