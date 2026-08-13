import 'package:flutter/material.dart';

import '../../../core/theme/retro_theme.dart';
import '../controllers/game_controller.dart';
import '../models/mine_cell.dart';

class GameResultPanel extends StatelessWidget {
  const GameResultPanel({
    super.key,
    required this.game,
    required this.onPlayAgain,
    required this.onChooseLevel,
    required this.onGoHome,
  });

  final GameController game;
  final VoidCallback onPlayAgain;
  final VoidCallback onChooseLevel;
  final VoidCallback onGoHome;

  @override
  Widget build(BuildContext context) {
    final won = game.status == GameStatus.won;
    final foreground = won ? RetroColors.background : Colors.white;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
      color: won ? RetroColors.neon : RetroColors.danger,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            won ? '¡NIVEL COMPLETADO!' : 'FIN DEL JUEGO',
            style: TextStyle(color: foreground, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(
            'Puntuación: ${game.score}',
            style: TextStyle(color: foreground),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                onPressed: onPlayAgain,
                icon: const Icon(Icons.replay),
                label: const Text('REINTENTAR'),
                style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white, // Texto e icono
                side: const BorderSide(
                  color: Colors.white,
                ),
              ),


              ),
              OutlinedButton.icon(
                onPressed: onChooseLevel,
                icon: const Icon(Icons.list_alt),
                label: const Text('NIVELES'),
                style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white, // Texto e icono
                side: const BorderSide(
                  color: Colors.white,
                ),
              ),
                

                
              ),
              OutlinedButton.icon(
                onPressed: onGoHome,
                icon: const Icon(Icons.home_outlined),
                label: const Text('INICIO'),
                style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white, // Texto e icono
                side: const BorderSide(
                  color: Colors.white,
                ),
              ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
