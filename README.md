# Game of Life

A simple implementation of Conway's Game of Life using Flutter. This project provides a visual simulation of the cellular automaton devised by John Horton Conway.

## Features

- **Visual Simulation:** Watch the Game of Life unfold on a grid.
- **Advance Manually:** Step through the simulation one generation at a time.
- **Auto-Advance:** Let the simulation run automatically.
- **Reset/Randomize:** Start over with a new, randomly generated initial state.
- **Learn More:** An "About" screen that links to the [Wikipedia page for Conway's Game of Life](https://en.wikipedia.org/wiki/Conway%27s_Game_of_Life).

## How to Run

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/D3-LIGHTNING/game_of_life.git
    cd game_of_life
    ```
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the app:**
    ```bash
    flutter run
    ```

## Project Structure

The project is structured as follows:

- `lib/main.dart`: The main entry point of the application.
- `lib/simulator_screen.dart`: The main screen of the app, containing the simulation grid and controls.
- `lib/game_of_life_simulator.dart`: The core logic for the Game of Life simulation, including the rules for cell survival and reproduction.
- `lib/about_game_screen.dart`: A screen that displays the Wikipedia page for Conway's Game of Life.

## Contributing

Contributions are welcome! Please feel free to open an issue or submit a pull request.