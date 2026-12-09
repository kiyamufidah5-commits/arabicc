import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'services/materi_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  materiState.load();
  runApp(const ArabiyyaApp());
}

class ArabiyyaApp extends StatelessWidget {
  const ArabiyyaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arabiyya',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}
