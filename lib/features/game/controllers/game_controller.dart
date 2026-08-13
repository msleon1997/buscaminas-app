import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/mine_cell.dart';

class GameController extends ChangeNotifier {
  GameController(this.level) {
    _createBoard();
  }

  final GameLevel level;
  final Random _random = Random();

  late List<List<MineCell>> board;
  GameStatus status = GameStatus.ready;
  int score = 0;
  int flags = 0;
  int elapsed = 0;
  Timer? _timer;

  int get remainingMines => level.mines - flags;

  int get remainingSeconds {
    if (level.seconds == null) {
      return 0;
    }

    return max(0, level.seconds! - elapsed);
  }

  void restart() {
    _timer?.cancel();
    score = 0;
    flags = 0;
    elapsed = 0;
    status = GameStatus.ready;
    _createBoard();
    notifyListeners();
  }

  void reveal(int row, int column) {
    final cell = board[row][column];

    if (_isGameOver || cell.flagged) {
      return;
    }

    _startGame();

    if (cell.hasMine) {
      cell.revealed = true;
      status = GameStatus.lost;
      _timer?.cancel();
      notifyListeners();
      return;
    }

    _revealSafeArea(row, column);
    _checkWin();
    notifyListeners();
  }

  void toggleFlag(int row, int column) {
    final cell = board[row][column];

    if (_isGameOver || cell.revealed) {
      return;
    }

    _startGame();
    cell.flagged = !cell.flagged;
    flags += cell.flagged ? 1 : -1;
    notifyListeners();
  }

  bool get _isGameOver =>
      status == GameStatus.won || status == GameStatus.lost;

  void _createBoard() {
    board = List.generate(
      level.rows,
      (_) => List.generate(level.columns, (_) => MineCell()),
    );

    var placedMines = 0;

    while (placedMines < level.mines) {
      final cell = board[_random.nextInt(level.rows)][
          _random.nextInt(level.columns)];

      if (!cell.hasMine) {
        cell.hasMine = true;
        placedMines++;
      }
    }

    for (var row = 0; row < level.rows; row++) {
      for (var column = 0; column < level.columns; column++) {
        board[row][column].adjacentMines = _neighbors(row, column)
            .where((cell) => cell.hasMine)
            .length;
      }
    }
  }

  Iterable<MineCell> _neighbors(int row, int column) sync* {
    for (var neighborRow = row - 1; neighborRow <= row + 1; neighborRow++) {
      for (var neighborColumn = column - 1;
          neighborColumn <= column + 1;
          neighborColumn++) {
        final isCurrentCell =
            neighborRow == row && neighborColumn == column;
        final isInsideBoard =
            neighborRow >= 0 &&
            neighborColumn >= 0 &&
            neighborRow < level.rows &&
            neighborColumn < level.columns;

        if (!isCurrentCell && isInsideBoard) {
          yield board[neighborRow][neighborColumn];
        }
      }
    }
  }

  void _startGame() {
    if (status != GameStatus.ready) {
      return;
    }

    status = GameStatus.playing;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      elapsed++;

      if (level.seconds != null && elapsed >= level.seconds!) {
        status = GameStatus.lost;
        _timer?.cancel();
      }

      notifyListeners();
    });
  }

  void _revealSafeArea(int row, int column) {
    final cell = board[row][column];

    if (cell.revealed || cell.flagged || cell.hasMine) {
      return;
    }

    cell.revealed = true;
    score += 10;

    if (cell.adjacentMines != 0) {
      return;
    }

    for (var neighborRow = row - 1; neighborRow <= row + 1; neighborRow++) {
      for (var neighborColumn = column - 1;
          neighborColumn <= column + 1;
          neighborColumn++) {
        final isInsideBoard =
            neighborRow >= 0 &&
            neighborColumn >= 0 &&
            neighborRow < level.rows &&
            neighborColumn < level.columns;

        if (isInsideBoard) {
          _revealSafeArea(neighborRow, neighborColumn);
        }
      }
    }
  }

  void _checkWin() {
    final hasRevealedEverySafeCell = board
        .expand((row) => row)
        .every((cell) => cell.hasMine || cell.revealed);

    if (!hasRevealedEverySafeCell) {
      return;
    }

    status = GameStatus.won;
    score += 500 + (level.seconds == null ? 0 : remainingSeconds * 10);
    _timer?.cancel();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
