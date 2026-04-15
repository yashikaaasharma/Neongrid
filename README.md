# NeonGrid

NeonGrid is a high-performance, networked multiplayer Tron-style lightbike game built in Java. It features true retro 60FPS fluid aesthetics using procedural trails and mathematically synthesized Audio.

## Features
- **Local Practice (PvE)**: Adaptive AI Bots that dynamically predict crashes and attempt to cut you off.
- **Local PvP Split-Screen**: Dual viewports managing a 2500x2000 digital arena natively mapped to 2 players on a single keyboard.
- **Network Multiplayer**: Ultra low-latency Socket topology stripping out heavy Java Object serialization in favor of pure byte arrays.
- **Pure Synthwave Audio**: Zero external `.wav` files. Sound effects are written through real-time mathematical Sine-sweep generators using LibGDX AudioDevice APIs.
- **Dynamic Fading Trails**: True to classic "Snake" adaptations, trails gradually erase behind you, preventing the board from becoming indefinitely congested!

## Preview

![NeonGrid Gameplay](gameplay.gif)

## Build and Run
This project utilizes a completely autonomous setup. You do NOT need to install anything other than Java 11+.

**To Setup (Run Once):**
```cmd
setup.bat
```
This automatically fetches the Gradle wrapper binaries and pulls down the LibGDX framework from Maven, compiling the native OpenGL bindings directly to your machine.

**To Play:**
```cmd
run-game.bat
```
It will automatically launch in native Fullscreen mode. Enjoy!
