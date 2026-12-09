enum LevelMateri { dasar, menengah, lanjut }
enum KategoriMateri { nahwu, sharaf, qawaid }

class ContohKalimat {
  final String arab;
  final String terjemahan;
  final String? keterangan;
  const ContohKalimat({required this.arab, required this.terjemahan, this.keterangan});
}

class BarisTashrif {
  final String label;
  final String bentuk;
  const BarisTashrif({required this.label, required this.bentuk});
}

class BabMateri {
  final String id, judul, judulArab, ringkasan;
  final LevelMateri level;
  final KategoriMateri kategori;
  final List<String> penjelasan;
  final List<ContohKalimat> contoh;
  final List<BarisTashrif>? tashrif;
  final String? catatanIrab;
  const BabMateri({required this.id, required this.judul, required this.judulArab, required this.ringkasan, required this.level, required this.kategori, required this.penjelasan, this.contoh = const [], this.tashrif, this.catatanIrab});
}
