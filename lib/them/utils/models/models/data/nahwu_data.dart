import '../models/materi.dart';

final List<BabMateri> nahwuData = [
  BabMateri(id: 'nahwu_1', judul: 'Pengenalan Ilmu Nahwu', judulArab: 'مُقَدِّمَة النَّحْو', ringkasan: 'Apa itu nahwu dan mengapa penting dipelajari.', level: LevelMateri.dasar, kategori: KategoriMateri.nahwu, penjelasan: ['Ilmu Nahwu adalah ilmu yang mempelajari kaidah-kaidah bahasa Arab.', 'Contoh: كَتَبَ زَيْدٌ'], catatanIrab: 'زَيْدٌ : fa\'il, marfu\'.', contoh: [ContohKalimat(arab: 'كِتَابٌ جَدِيدٌ', terjemahan: 'Buku baru.', keterangan: 'كِتَابٌ : mubtada\'.')]),
  BabMateri(id: 'nahwu_2', judul: 'Isim, Fi\'il, dan Huruf', judulArab: 'الْاِسْم وَالْفِعْل وَالْحَرْف', ringkasan: 'Tiga jenis kata dalam bahasa Arab.', level: LevelMateri.dasar, kategori: KategoriMateri.nahwu, penjelasan: ['Kata dalam bahasa Arab terbagi tiga.'], contoh: [ContohKalimat(arab: 'كَتَبَ مُحَمَّدٌ الرِّسَالَةَ', terjemahan: 'Muhammad menulis surat.')]),
];
