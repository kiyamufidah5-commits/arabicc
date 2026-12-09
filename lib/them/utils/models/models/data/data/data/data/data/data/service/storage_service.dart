import 'package:shared_preferences/shared_preferences.dart';
class StorageService {
  static const _keyBookmark = 'bookmark_ids';
  static const _keySelesai = 'selesai_ids';
  static Future<Set<String>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_keyBookmark) ?? []).toSet();
  }
  static Future<void> toggleBookmark(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = (prefs.getStringList(_keyBookmark) ?? []).toSet();
    if (list.contains(id)) { list.remove(id); } else { list.add(id); }
    await prefs.setStringList(_keyBookmark, list.toList());
  }
  static Future<Set<String>> getSelesai() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_keySelesai) ?? []).toSet();
  }
  static Future<void> tandaiSelesai(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = (prefs.getStringList(_keySelesai) ?? []).toSet();
    list.add(id);
    await prefs.setStringList(_keySelesai, list.toList());
  }
}
