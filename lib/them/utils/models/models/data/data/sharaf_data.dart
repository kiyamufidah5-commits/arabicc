import '../models/materi.dart';

final List<BabMateri> sharafData = [
  BabMateri(id: 'sharaf_1', judul: 'Pengenalan Ilmu Sharaf', judulArab: 'مُقَدِّمَة الصَّرْف', ringkasan: 'Ilmu tentang perubahan bentuk kata.', level: LevelMateri.dasar, kategori: KategoriMateri.sharaf, penjelasan: ['Ilmu Sharaf mempelajari perubahan bentuk kata.'], contoh: [ContohKalimat(arab: 'كَتَبَ — كَاتِبٌ', terjemahan: 'menulis — penulis.')]),
  BabMateri(id: 'sharaf_2', judul: 'Fi\'il Madhi, Mudhari\', Amr', judulArab: 'الْفِعْل', ringkasan: 'Tiga pembagian fi\'il.', level: LevelMateri.dasar, kategori: KategoriMateri.sharaf, penjelasan: ['Fi\'il Madhi, Mudhari\', Amr.'], tashrif: [BarisTashrif(label: 'Madhi', bentuk: 'كَتَبَ'), BarisTashrif(label: 'Mudhari\'', bentuk: 'يَكْتُبُ')]),
];
