import 'package:flutter/material.dart';

import 'core/theme/retro_theme.dart';
import 'features/home/screens/home_screen.dart';

void main() {
  runApp(const MineRetroApp());
}

class MineRetroApp extends StatelessWidget {
  const MineRetroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mine Retro Adventure',
      theme: buildRetroTheme(),
      home: const HomeScreen(),
    );
  }
}
