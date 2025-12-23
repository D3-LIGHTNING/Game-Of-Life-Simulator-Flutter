import 'package:flutter/material.dart';
import 'package:game_of_life/simulator_screen.dart';

void main() {
  runApp(GameOfLifeSimulatorRoot());
}

class GameOfLifeSimulatorRoot extends StatelessWidget {
  const GameOfLifeSimulatorRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game of Life Simulator',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: const SimulatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
