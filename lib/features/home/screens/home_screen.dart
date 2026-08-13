import 'package:flutter/material.dart';

import '../../../core/theme/retro_theme.dart';
import '../../game/screens/level_selector_screen.dart';
import '../widgets/menu_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  const Icon(
                    Icons.grid_4x4_rounded,
                    size: 72,
                    color: RetroColors.neon,
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'MINE RETRO',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                    ),
                  ),
                  const Text(
                    'ADVENTURE',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: RetroColors.accent,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 5,
                    ),
                  ),
                  const SizedBox(height: 42),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const LevelSelectorScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('JUGAR'),
                  ),
                  const SizedBox(height: 12),
                  const MenuButton(
                    icon: Icons.emoji_events_outlined,
                    text: 'PUNTUACIONES',
                  ),
                  const SizedBox(height: 12),
                  const MenuButton(
                    icon: Icons.star_outline_rounded,
                    text: 'LOGROS',
                  ),
                  const SizedBox(height: 12),
                  const MenuButton(
                    icon: Icons.settings_outlined,
                    text: 'CONFIGURACIÓN',
                  ),
                  const Spacer(),
                  const Text(
                    'Toca para revelar · Mantén pulsado para marcar',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
