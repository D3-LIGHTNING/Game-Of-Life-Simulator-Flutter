class GameOfLifeSimulator {
  late List<List<bool>> _state;

  GameOfLifeSimulator({required List<List<bool>> initialState}) {
    _assertStateIsValid(initialState);
    _state = initialState;
  }

  void _assertStateIsValid(List<List<bool>> state) {
    if (state.isEmpty) throw ArgumentError('State cannot be empty');

    int rowLength = state[0].length;
    for (List<bool> row in state) {
      if (row.length != rowLength) {
        throw ArgumentError('All rows must have the same length');
      }
    }
  }

  List<List<bool>> createNextGeneration() {
    List<List<bool>> newState = List.generate(
      _state.length,
      (index) => List.filled(_state[0].length, false),
    );

    for (int i = 0; i < _state.length; i++) {
      for (int j = 0; j < _state[i].length; j++) {
        int liveNeigbors = _countLiveNeighbors(i, j);

        if (_state[i][j]) {
          newState[i][j] = liveNeigbors == 2 || liveNeigbors == 3;
        } else {
          newState[i][j] = liveNeigbors == 3;
        }
      }
    }

    _state = newState;

    return _createDeepCopy;
  }

  List<List<bool>> get _createDeepCopy =>
      _state.map((row) => List<bool>.from(row)).toList();

  static const List<List<int>> _directions = [
    [-1, -1],
    [-1, 0],
    [-1, 1],
    [0, -1],
    [0, 1],
    [1, -1],
    [1, 0],
    [1, 1],
  ];

  int _countLiveNeighbors(int x, int y) {
    int count = 0;

    for (List<int> direction in GameOfLifeSimulator._directions) {
      int newX = x + direction[0];
      int newY = y + direction[1];

      if (newX >= 0 &&
          newX < _state.length &&
          newY >= 0 &&
          newY < _state[newX].length) {
        if (_state[newX][newY]) {
          count++;
        }
      }
    }

    return count;
  }
}
