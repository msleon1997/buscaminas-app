import 'package:flutter/material.dart';

import '../../../core/theme/retro_theme.dart';
import '../controllers/game_controller.dart';
import '../models/mine_cell.dart';

class GameStatusBar extends StatelessWidget {
  const GameStatusBar({super.key, required this.game});

  final GameController game;

  @override
  Widget build(BuildContext context) {
    final time = game.level.seconds == null
        ? '${game.elapsed}s'
        : '${game.remainingSeconds}s';

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _GameStat(icon: Icons.flag_rounded, value: '${game.remainingMines}'),
          const Spacer(),
          Text(_faceFor(game.status), style: const TextStyle(fontSize: 31)),
          const Spacer(),
          _GameStat(icon: Icons.timer_outlined, value: time),
        ],
      ),
    );
  }

  String _faceFor(GameStatus status) {
    return switch (status) {
      GameStatus.lost => '💥',
      GameStatus.won => '😎',
      _ => '🙂',
    };
  }
}

class _GameStat extends StatelessWidget {
  const _GameStat({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: RetroColors.neon),
        const SizedBox(width: 5),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
