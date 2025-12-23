import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:game_of_life/about_game_screen.dart';
import 'package:game_of_life/game_of_life_simulator.dart';

class SimulatorScreen extends StatefulWidget {
  const SimulatorScreen({super.key});

  @override
  State<SimulatorScreen> createState() => _SimulatorScreenState();
}

class _SimulatorScreenState extends State<SimulatorScreen> {
  late List<List<bool>> _currentState;
  late GameOfLifeSimulator _simulator;
  Timer? _autoUpdateTimer;

  @override
  void initState() {
    _initializeSimulator();
    super.initState();
  }

  void _initializeSimulator() {
    _currentState = _generateRandomState(rows: 12, cols: 12);
    _simulator = GameOfLifeSimulator(initialState: _currentState);
  }

  List<List<bool>> _generateRandomState({
    required int rows,
    required int cols,
    double aliveProbability = 0.3,
  }) {
    final random = Random();

    return List.generate(
      rows,
      (index) =>
          List.generate(cols, (col) => random.nextDouble() < aliveProbability),
    );
  }

  void _onAdvanceFloatingActionButtonPressed() {
    setState(() {
      _currentState = _simulator.createNextGeneration();
    });
  }

  void _onResetFloatingActionButtonPressed() {
    setState(() {
      _initializeSimulator();
    });
  }

  void _onAutoUpdateTimerPressed() {
    setState(() {
      if (_autoUpdateTimer?.isActive ?? false) {
        _autoUpdateTimer?.cancel();
        _autoUpdateTimer = null;
      } else {
        _autoUpdateTimer = Timer.periodic(
          const Duration(milliseconds: 200),
          (timer) => _onAdvanceFloatingActionButtonPressed(),
        );
      }
    });
  }

  void _onAboutGamePressed() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AboutGameScreen(),
      ),
    );
  }

  List<TableRow> _buildTableRows() {
    return _currentState
        .map(
          (row) => TableRow(
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.onSurface,
                width: 1.0,
              ),
            ),
            children: _buildTableCells(row),
          ),
        )
        .toList();
  }

  List<Widget> _buildTableCells(List<bool> row) {
    return row
        .map(
          (alive) => SizedBox(
            height: 50,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              margin: EdgeInsets.all(8),
              color: alive
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
            ),
          ),
        )
        .toList();
  }

  void _onMoreOptionsPressed() {
    showMenu(
      context: context,
      items: [
        PopupMenuItem(
          onTap: _onAutoUpdateTimerPressed,
          child: Text(
            'Advance Automatically ${_autoUpdateTimer?.isActive ?? false ? "(On)" : "(Off)"}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        PopupMenuItem(
          onTap: _onAboutGamePressed,
          child: Text(
            'About game of life',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
      position: RelativeRect.fromLTRB(
        MediaQuery.of(context).size.width,
        kToolbarHeight,
        0,
        0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Game of Life Simulator'),
        actions: [
          IconButton(
            onPressed: _onMoreOptionsPressed,
            icon: Icon(Icons.more_vert),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Use the buttons below to advance the simulation or reset it with a new random state.",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            SizedBox(height: 20),
            Table(
              border: TableBorder.all(
                color: Theme.of(context).colorScheme.onSurface,
                width: 2.0,
              ),
              children: _buildTableRows(),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
            onPressed: _onResetFloatingActionButtonPressed,
            child: Text(
              "Reset and randomize",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          SizedBox(width: 20),

          ElevatedButton(
            onPressed: _autoUpdateTimer == null
                ? _onAdvanceFloatingActionButtonPressed
                : null,

            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Advance", style: Theme.of(context).textTheme.bodyMedium),
                Icon(Icons.skip_next),
              ],
            ),
          ),
        ],
      ),
    );
  }
}