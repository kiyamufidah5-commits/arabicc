String sapaanSesuaiWaktu() {
  final jam = DateTime.now().hour;
  if (jam >= 4 && jam < 11) { return 'Shabahul Khair! ☀️'; }
  else if (jam >= 11 && jam < 15) { return 'Naharak Sa\'id! 🌤️'; }
  else if (jam >= 15 && jam < 18) { return 'Masaul Khair! 🌅'; }
  else { return 'Lailatun Sa\'idah! 🌙'; }
}

String subSapaan() {
  final jam = DateTime.now().hour;
  if (jam >= 4 && jam < 11) return 'Selamat pagi, mari mulai belajar.';
  if (jam >= 11 && jam < 15) return 'Selamat siang, semangat menimba ilmu!';
  if (jam >= 15 && jam < 18) return 'Selamat sore, lanjutkan belajarmu.';
  return 'Selamat malam, waktu yang tenang untuk belajar.';
}
