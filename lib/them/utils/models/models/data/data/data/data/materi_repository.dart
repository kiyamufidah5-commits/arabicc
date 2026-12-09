import '../models/materi.dart';
import 'nahwu_data.dart';
import 'sharaf_data.dart';
import 'qawaid_data.dart';

class MateriRepository {
  static List<BabMateri> byKategori(KategoriMateri kategori) {
    switch (kategori) {
      case KategoriMateri.nahwu: return nahwuData;
      case KategoriMateri.sharaf: return sharafData;
      case KategoriMateri.qawaid: return qawaidData;
    }
  }
  static String kategoriLabel(KategoriMateri k) {
    switch (k) { case KategoriMateri.nahwu: return 'Nahwu'; case KategoriMateri.sharaf: return 'Sharaf'; case KategoriMateri.qawaid: return 'Qawaid'; }
  }
}
