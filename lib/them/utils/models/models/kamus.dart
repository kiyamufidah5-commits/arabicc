enum JenisKata { isim, fiil, huruf }

class EntriKamus {
  final String arab, latin, indonesia;
  final JenisKata jenis;
  const EntriKamus({required this.arab, required this.latin, required this.indonesia, required this.jenis});
}

String jenisKataLabel(JenisKata j) {
  switch (j) { case JenisKata.isim: return 'Isim'; case JenisKata.fiil: return 'Fi\'il'; case JenisKata.huruf: return 'Huruf'; }
}
