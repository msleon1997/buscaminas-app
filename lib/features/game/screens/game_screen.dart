import 'package:flutter/material.dart';

import '../../../core/theme/retro_theme.dart';
import '../controllers/game_controller.dart';
import '../models/mine_cell.dart';
import '../widgets/game_result_panel.dart';
import '../widgets/game_status_bar.dart';
import '../widgets/mine_board.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.level});

  final GameLevel level;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final GameController game = GameController(widget.level);

  @override
  void dispose() {
    game.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: game,
      builder: (context, _) {
        final isFinished =
            game.status == GameStatus.won || game.status == GameStatus.lost;

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.level.name.toUpperCase()),
            leading: IconButton(
              tooltip: 'Atrás',
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back),
            ),
            actions: [
              IconButton(
                tooltip: 'Volver al inicio',
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                icon: const Icon(Icons.home_outlined),
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                GameStatusBar(game: game),
                Text(
                  'PUNTOS ${game.score}',
                  style: const TextStyle(
                    color: RetroColors.accent,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                Expanded(child: MineBoard(game: game)),
                if (isFinished)
                  GameResultPanel(
                    game: game,
                    onPlayAgain: game.restart,
                    onChooseLevel: () => Navigator.of(context).pop(),
                    onGoHome: () => Navigator.of(context).popUntil(
                      (route) => route.isFirst,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
