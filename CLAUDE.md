# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**SmartTenis** (Telebolito) is a tennis/pong-style game built with Godot 4.4, targeting mobile and web platforms. The game features player vs AI gameplay with score tracking.

## Development Commands

### Running the Game
- Open the project in Godot Editor: Launch Godot and open `project.godot`
- Run from editor: Press F5 or click the "Play" button
- Run specific scene: Press F6 or click "Play Scene" button

### Exporting
- Export to Web: Project → Export → Web preset (exports to `../../smartrabbit.co/public/juego/telebolito.html`)
- Web export is configured with mobile rendering method and viewport stretching

## Architecture

### Scene Hierarchy
The main scene ([main.tscn](main.tscn)) is controlled by [level.gd](level.gd) and contains:
- **Court**: Visual background sprite
- **Walls** (`wall1`, `wall2`): Top and bottom collision boundaries
- **Goals** (`arco1`, `arco2`): Left and right goal areas for scoring
- **Player paddle** (`raqueta1`): User-controlled paddle on the left
- **AI paddle** (`Oponent`): AI-controlled paddle on the right
- **Ball**: Physics-driven ball entity
- **UI**: Score labels (`Marcardor`, `MarcardorOponente`)

### Core Scripts

#### [level.gd](level.gd)
Main game controller attached to the root Node2D. Manages:
- Score tracking (`PlayerScore`, `OponenteScore`)
- Score display updates
- Game restart logic via `_restart_game()`
- Goal collision detection (`_on_arco_1_body_entered`, `_on_arco_2_body_entered`)
- Ball launch timer coordination

#### [ball.gd](ball.gd)
Ball physics (extends `CharacterBody2D`, class name `Ball`). Handles:
- Ball movement with `speed` (1650) and `direction` vector
- Collision detection using `move_and_collide()`
- Bounce physics using `direction.bounce(collide.get_normal())`
- Ball reset with random initial direction
- Audio playback on collision
- References to walls and audio player via `@onready` node paths

#### [raqueta.gd](raqueta.gd)
Player paddle controller (extends `CharacterBody2D`). Features:
- Keyboard input handling (`ui_up`, `ui_down`)
- Movement speed: 400
- Collision prevention with ball (restores previous position if collision detected)
- Uses `move_and_slide()` for movement

#### [oponente.gd](oponente.gd)
AI opponent paddle (extends `CharacterBody2D`). Features:
- Tracks ball position via `_get_direction()`
- Dead zone of 25 pixels to prevent jittering
- Movement speed: 300
- Same collision prevention logic as player paddle
- Automatically follows ball Y position

### Physics and Movement
- Ball uses `move_and_collide()` for precise collision detection and bounce calculations
- Paddles use `move_and_slide()` for smooth character movement
- Collision prevention: Paddles restore their previous position if they collide with the ball (prevents pushing the ball)
- Ball bounces off walls using normal vector reflection

### Node References
Scripts use `@onready` with relative node paths (e.g., `$"../ball"`, `$"../wall1"`). When modifying scene structure, ensure these paths remain valid.

## Project Configuration
- Engine: Godot 4.4
- Target: Mobile and Web
- Resolution: 1280x720 with viewport stretching
- Rendering: Mobile renderer
- Main scene: [main.tscn](main.tscn)
