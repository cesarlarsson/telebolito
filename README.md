# SmartPong (Telebolito)

A tennis/pong-style game built with Godot Engine 4.4.

![Game Preview](preview.png)

## Description

SmartPong is a classic pong game featuring player vs AI gameplay. Control your paddle to hit the ball past your opponent and score points. The AI opponent automatically tracks and responds to the ball's position.

## Requirements

- [Godot Engine 4.4](https://godotengine.org/download) or higher

## Setup

1. **Install Godot Engine**
   - Download Godot 4.4+ from [godotengine.org](https://godotengine.org/download)
   - Install or extract the engine

2. **Open the Project**
   - Launch Godot Engine
   - Click "Import" on the project manager
   - Navigate to this directory and select `project.godot`
   - Click "Import & Edit"

3. **Run the Game**
   - Press `F5` or click the "Play" button in the top-right corner
   - The game will launch in a new window

## Controls

- **Up Arrow**: Move paddle up
- **Down Arrow**: Move paddle down

## How to Play

- Use the arrow keys to move your paddle (left side)
- Hit the ball past the opponent's paddle (right side) to score
- First player to reach the target score wins
- The ball resets to center after each goal

## Export for Web

The game is configured to export to web:

1. Go to **Project → Export**
2. Select the **Web** preset
3. Click **Export Project**
4. The game will be exported as an HTML5 application

Current export path is configured to: `../../smartrabbit.co/public/juego/telebolito.html`

## Project Structure

- `main.tscn` - Main game scene
- `level.gd` - Game controller (scoring, restart logic)
- `ball.gd` - Ball physics and collision
- `ball.tscn` - Ball scene
- `raqueta.gd` - Player paddle controller
- `raqueta.tscn` - Paddle scene
- `oponente.gd` - AI opponent controller
- `court.png` - Court background texture
- `audio-bounce.ogg` - Ball bounce sound effect

## Technical Details

- **Engine**: Godot 4.4
- **Target Platforms**: Mobile, Web
- **Resolution**: 1280x720 (viewport stretching)
- **Rendering Method**: Mobile renderer
