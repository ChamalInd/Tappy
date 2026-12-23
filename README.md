# Tappy

A small Flappy Bird-style arcade game made with Godot. Tap Space to stay in the air, fly through the gaps between the pipes and beat your high score.

## Screenshots

| Main menu | Gameplay | Game over |
|:---:|:---:|:---:|
| ![Main menu](screenshots/main_menu.png) | ![Gameplay](screenshots/gameplay.png) | ![Game over](screenshots/game_over.png) |

## Features

- One-button controls
- Pipes that spawn at random heights
- Parallax scrolling background
- Score counter, with the high score saved between sessions
- Fade transitions between screens
- Sound effects and music

## Controls

| Key | Action |
|---|---|
| Space | Start the game, flap, and return to the menu after a game over |

## Getting started

You need [Godot 4.8](https://godotengine.org/download).

```bash
git clone https://github.com/ChamalInd/Tappy.git
```

1. Open Godot and click **Import**.
2. Select `project.godot` in the `Tappy` folder.
3. Press **F5** to run the game.

## How to play

Each tap of Space makes Tappy flap upwards, and gravity pulls it back down. You get one point for each gap you pass through. The run ends if you hit a pipe or the ground.

## Project structure

```
Tappy/
├── assets/      # Audio, backgrounds, fonts and sprites
├── globals/     # Autoloads: score manager and signal hub
├── resources/   # Label settings
└── scenes/      # Game scenes and their scripts
```