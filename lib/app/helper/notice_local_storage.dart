import 'package:shared_preferences/shared_preferences.dart';

class NoticeLocalStorage {
  NoticeLocalStorage({required this.preferences});

  final SharedPreferences preferences;
  static const _readIdsKey = 'notice_read_ids';

  /// Returns all saved read notice IDs.
  List<String> getReadIds() {
    return preferences.getStringList(_readIdsKey) ?? [];
  }

  /// Marks a single notice ID as read.
  Future<void> addReadId(String id) async {
    final ids = getReadIds();
    if (!ids.contains(id)) {
      ids.add(id);
      await preferences.setStringList(_readIdsKey, ids);
    }
  }

  /// Marks multiple notice IDs as read at once.
  Future<void> addAllReadIds(List<String> idsToRead) async {
    final ids = getReadIds();
    bool hasChanges = false;

    for (final id in idsToRead) {
      if (!ids.contains(id)) {
        ids.add(id);
        hasChanges = true;
      }
    }

    if (hasChanges) {
      await preferences.setStringList(_readIdsKey, ids);
    }
  }

  /// Clear read history on logout or reset.
  Future<void> clearReadIds() async {
    await preferences.remove(_readIdsKey);
  }
}
