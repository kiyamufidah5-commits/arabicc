import '../models/kamus.dart';
import 'kamus_data.dart';

class KamusRepository {
  static String _normalize(String s) {
    return s.replaceAll(RegExp(r'[\u064B-\u0652\u0670\u0640]'), '').replaceAll('أ', 'ا').replaceAll('إ', 'ا').replaceAll('آ', 'ا').replaceAll('ة', 'ه').replaceAll('ى', 'ي').trim().toLowerCase();
  }
  static List<EntriKamus> cari(String query) {
    if (query.trim().isEmpty) return [];
    final q = _normalize(query);
    return kamusData.where((e) {
      return _normalize(e.arab).contains(q) || e.indonesia.toLowerCase().contains(q) || e.latin.toLowerCase().contains(q);
    }).toList();
  }
  static int get totalKata => kamusData.length;
}
