import 'package:flutter/material.dart';

import 'citations.dart';
import 'historique_store.dart';
import 'splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FavoritesStore.instance.load();
  await HistoriqueStore.instance.load();
  runApp(const NeoWisdomApp());
}

class NeoWisdomApp extends StatelessWidget {
  const NeoWisdomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NeoWisdom',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF13051F),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC05EFF),
          brightness: Brightness.dark,
        ),
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
