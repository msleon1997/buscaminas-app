import 'package:flutter/material.dart';

import '../../../core/theme/retro_theme.dart';
import '../models/mine_cell.dart';
import 'game_screen.dart';

class LevelSelectorScreen extends StatelessWidget {
  const LevelSelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SELECCIONA UN NIVEL'),
        leading: const BackButton(),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: GameLevel.levels.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final level = GameLevel.levels[index];
          final time = _formattedTime(level.seconds);

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: RetroColors.surfaceLight,
                child: Text('${index + 1}'),
              ),
              title: Text(level.name.toUpperCase()),
              subtitle: Text(
                '${level.rows}×${level.columns} · '
                '${level.mines} minas · $time',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => GameScreen(level: level),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  String _formattedTime(int? seconds) {
    if (seconds == null) {
      return 'sin límite';
    }

    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }
}
