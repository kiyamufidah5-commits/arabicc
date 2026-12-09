import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/greeting_header.dart';
import '../widgets/menu_card.dart';
import '../models/materi.dart';
import 'materi_list_screen.dart';
import 'kamus_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
      const GreetingHeader(),
      const SizedBox(height: 20),
      GridView.count(crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), mainAxisSpacing: 16, crossAxisSpacing: 16, children: [
        MenuCard(title: 'Nahwu', arabicTitle: 'نَحْو', icon: Icons.account_tree, color: AppColors.biruLembut, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MateriListScreen(kategori: KategoriMateri.nahwu)))),
        MenuCard(title: 'Kamus', arabicTitle: 'قَامُوس', icon: Icons.search, color: AppColors.pinkLembut, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KamusScreen()))),
      ]),
    ]))));
  }
}
