import 'package:flutter_test/flutter_test.dart';
import 'package:mine_retro_adventure/features/game/controllers/game_controller.dart';
import 'package:mine_retro_adventure/features/game/models/mine_cell.dart';

void main() {
  test('creates exactly the requested number of mines', () {
    final game = GameController(
      const GameLevel(name: 'Test', rows: 5, columns: 5, mines: 3),
    );

    final mines = game.board
        .expand((row) => row)
        .where((cell) => cell.hasMine);

    expect(mines, hasLength(3));
    game.dispose();
  });

  test('restart clears progress and creates a new ready board', () {
    final game = GameController(
      const GameLevel(name: 'Test', rows: 5, columns: 5, mines: 3),
    );

    game.reveal(0, 0);
    game.restart();

    expect(game.status, GameStatus.ready);
    expect(game.score, 0);
    expect(game.flags, 0);
    expect(game.elapsed, 0);
    game.dispose();
  });
}
