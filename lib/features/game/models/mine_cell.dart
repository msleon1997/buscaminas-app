class MineCell {
  MineCell({
    this.hasMine = false,
    this.revealed = false,
    this.flagged = false,
    this.adjacentMines = 0,
  });

  bool hasMine;
  bool revealed;
  bool flagged;
  int adjacentMines;
}

enum GameStatus { ready, playing, won, lost }

class GameLevel {
  const GameLevel({
    required this.name,
    required this.rows,
    required this.columns,
    required this.mines,
    this.seconds,
  });

  final String name;
  final int rows;
  final int columns;
  final int mines;
  final int? seconds;

  static const levels = [
    GameLevel(name: 'Primer paso', rows: 5, columns: 5, mines: 3),
    GameLevel(
      name: 'Explorador',
      rows: 8,
      columns: 8,
      mines: 8,
      seconds: 300,
    ),
    GameLevel(
      name: 'Aventurero',
      rows: 10,
      columns: 10,
      mines: 15,
      seconds: 180,
    ),
    GameLevel(
      name: 'Estratega',
      rows: 12,
      columns: 12,
      mines: 25,
      seconds: 120,
    ),
    GameLevel(
      name: 'Maestro retro',
      rows: 16,
      columns: 16,
      mines: 40,
      seconds: 90,
    ),
    GameLevel(
      name: 'Leyenda',
      rows: 20,
      columns: 20,
      mines: 70,
      seconds: 60,
    ),
  ];
}
