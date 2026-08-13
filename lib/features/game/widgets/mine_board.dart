import 'package:flutter/material.dart';

import '../../../core/theme/retro_theme.dart';
import '../controllers/game_controller.dart';
import '../models/mine_cell.dart';

class MineBoard extends StatelessWidget {
  const MineBoard({super.key, required this.game});

  final GameController game;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cellSize = (constraints.maxWidth - 24) / game.level.columns;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: SizedBox(
              width: cellSize * game.level.columns,
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: game.level.columns,
                ),
                itemCount: game.level.rows * game.level.columns,
                itemBuilder: (_, index) {
                  final row = index ~/ game.level.columns;
                  final column = index % game.level.columns;
                  final cell = game.board[row][column];

                  return MineCellButton(
                    cell: cell,
                    onTap: () => game.reveal(row, column),
                    onLongPress: () => game.toggleFlag(row, column),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class MineCellButton extends StatelessWidget {
  const MineCellButton({
    super.key,
    required this.cell,
    required this.onTap,
    required this.onLongPress,
  });

  final MineCell cell;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final background = _backgroundFor(cell);
    final text = _textFor(cell);

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        decoration: BoxDecoration(
          color: background,
          border: Border.all(color: RetroColors.background, width: 1.2),
          boxShadow: cell.revealed
              ? null
              : const [
                  BoxShadow(color: Colors.black54, offset: Offset(1, 2)),
                ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: _textColorFor(cell),
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }

  Color _backgroundFor(MineCell cell) {
    if (!cell.revealed) {
      return RetroColors.surfaceLight;
    }

    return cell.hasMine ? RetroColors.danger : RetroColors.surface;
  }

  String _textFor(MineCell cell) {
    if (!cell.revealed) {
      return cell.flagged ? '⚑' : '';
    }

    if (cell.hasMine) {
      return '💣';
    }

    return cell.adjacentMines == 0 ? '' : '${cell.adjacentMines}';
  }

  Color _textColorFor(MineCell cell) {
    const colors = [
      Colors.white,
      Colors.lightBlueAccent,
      Colors.lightGreenAccent,
      Colors.orangeAccent,
      Colors.pinkAccent,
    ];
    final index = cell.adjacentMines > 4 ? 4 : cell.adjacentMines;

    return colors[index];
  }
}
