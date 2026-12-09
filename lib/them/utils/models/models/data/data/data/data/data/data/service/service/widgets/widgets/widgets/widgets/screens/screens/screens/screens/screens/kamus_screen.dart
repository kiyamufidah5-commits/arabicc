import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/kamus_repository.dart';
import '../models/kamus.dart';
import '../theme/app_theme.dart';
class KamusScreen extends StatefulWidget {
  const KamusScreen({super.key});
  @override
  State<KamusScreen> createState() => _KamusScreenState();
}
class _KamusScreenState extends State<KamusScreen> {
  List<EntriKamus> hasil = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Kamus')), body: Column(children: [
      TextField(onChanged: (v) => setState(() => hasil = KamusRepository.cari(v)), decoration: const InputDecoration(hintText: 'Cari kata...')),
      Expanded(child: ListView.builder(itemCount: hasil.length, itemBuilder: (c, i) => ListTile(title: Text(hasil[i].arab, style: AppTheme.arabic()), subtitle: Text('${hasil[i].indonesia} (${jenisKataLabel(hasil[i].jenis)})')))),
    ]));
  }
}
