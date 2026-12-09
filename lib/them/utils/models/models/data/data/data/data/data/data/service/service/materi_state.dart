import 'package:flutter/foundation.dart';
import 'storage_service.dart';
class MateriState extends ChangeNotifier {
  Set<String> bookmarks = {};
  Set<String> selesai = {};
  Future<void> load() async {
    bookmarks = await StorageService.getBookmarks();
    selesai = await StorageService.getSelesai();
    notifyListeners();
  }
  bool isBookmarked(String id) => bookmarks.contains(id);
  bool isSelesai(String id) => selesai.contains(id);
  Future<void> toggleBookmark(String id) async {
    await StorageService.toggleBookmark(id);
    bookmarks = await StorageService.getBookmarks();
    notifyListeners();
  }
  Future<void> tandaiSelesai(String id) async {
    await StorageService.tandaiSelesai(id);
    selesai = await StorageService.getSelesai();
    notifyListeners();
  }
}
final materiState = MateriState();
