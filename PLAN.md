# Neptune Game Clone - Implementation Plan

## Game Overview

**Neptune** (1982) is a side-scrolling arcade shooter where the player controls a submarine underwater, destroying or avoiding sea creatures while managing fuel and ammunition.

### Core Gameplay Mechanics
- **Player**: Submarine that moves in 4 cardinal directions
- **Weapons**: 
  - Laser (unlimited, shoots horizontally)
  - Bombs (limited: 20 per level, drops vertically)
- **Lives**: Start with 5 lives
- **Fuel**: Depletes during gameplay, refills between levels
- **Objective**: Survive scrolling levels, defeat enemies, avoid terrain

---

## Phase 1: Project Setup

### 1.1 Flutter Project Initialization
- Create Flutter project with proper configuration
- Set minimum SDK version for Flame compatibility
- Configure Android/iOS permissions (audio, vibration)

### 1.2 Dependencies Setup
- Add Flame game engine
- Add Flame Audio for sound effects
- Add Shared Preferences for data persistence
- Add state management solution (Riverpod/Bloc)

### 1.3 Project Structure
```
lib/
├── main.dart
├── app.dart
├── game/
│   ├── neptune_game.dart
│   ├── components/
│   │   ├── player/
│   │   │   ├── submarine.dart
│   │   │   ├── laser.dart
│   │   │   └── bomb.dart
│   │   ├── enemies/
│   │   │   ├── shark.dart
│   │   │   ├── jellyfish.dart
│   │   │   └── base_enemy.dart
│   │   └── environment/
│   │       ├── terrain.dart
│   │       └── obstacle.dart
│   ├── world/
│   │   ├── level.dart
│   │   ├── background.dart
│   │   └── parallax_layer.dart
│   └── managers/
│       ├── game_manager.dart
│       ├── collision_manager.dart
│       ├── spawn_manager.dart
│       ├── fuel_manager.dart
│       └── audio_manager.dart
├── screens/
│   ├── main_menu_screen.dart
│   ├── game_screen.dart
│   ├── pause_menu.dart
│   ├── game_over_screen.dart
│   └── settings_screen.dart
├── widgets/
│   ├── hud.dart
│   ├── joystick.dart
│   └── buttons.dart
├── models/
│   ├── game_state.dart
│   ├── player_state.dart
│   ├── level_data.dart
│   └── enemy_type.dart
├── utils/
│   ├── constants.dart
│   ├── assets.dart
│   └── helpers.dart
└── services/
    ├── storage_service.dart
    └── settings_service.dart

assets/
├── images/
│   ├── player/
│   ├── enemies/
│   ├── terrain/
│   ├── ui/
│   └── effects/
├── audio/
│   ├── sfx/
│   └── music/
└── fonts/
```

---

## Phase 2: Core Game Engine

### 2.1 Base Game Class
- Create NeptuneGame extending FlameGame
- Implement game loop with proper lifecycle
- Set up camera and viewport for mobile
- Configure game resolution and scaling

### 2.2 Player Submarine
- Create Submarine component extending SpriteAnimationComponent
- Implement 4-directional movement (up, down, left, right)
- Add touch/swipe controls for mobile
- Add virtual joystick support
- Implement submarine animations (idle, moving)
- Set up collision detection hitbox

### 2.3 Weapon Systems
- Create Laser component (horizontal projectile)
  - Unlimited ammo
  - Spawn from submarine position
  - Collision detection with enemies
  - Visual effect and cleanup
  
- Create Bomb component (vertical projectile)
  - Limited ammo (20 per level)
  - Drops downward from submarine
  - Explosion effect on impact
  - Collision with enemies and terrain

### 2.4 Scrolling System
- Implement auto-scrolling world (right to left)
- Create parallax background layers
  - Far background (slowest)
  - Mid-ground water effects
  - Near-ground terrain (fastest)
- Smooth camera following

---

## Phase 3: Enemies & Environment

### 3.1 Enemy System
- Create BaseEnemy abstract class
- Implement enemy spawning logic
- Add enemy movement patterns

### 3.2 Enemy Types
- **Shark**: Fast horizontal movement, aggressive tracking
- **Jellyfish**: Slow floating, vertical undulation
- **Eel**: Sinusoidal movement pattern
- **Anglerfish**: Appears from dark areas
- **Boss creatures**: End of level challenges (optional)

### 3.3 Terrain System
- Generate procedural terrain (top and bottom)
- Underground cave sections
- Collision detection with terrain
- Visual variety per level

### 3.4 Obstacles
- Rocks and coral formations
- Underwater plants
- Shipwrecks
- Mines (explosive obstacles)

---

## Phase 4: Game Mechanics

### 4.1 Lives System
- Start with 5 lives
- Lose life on enemy/terrain collision
- Visual feedback on death
- Respawn with brief invincibility

### 4.2 Fuel System
- Fuel depletes over time
- Visual fuel gauge on HUD
- Game over when fuel depletes
- Refuel between levels
- Fuel pickups (optional)

### 4.3 Level Progression
- Define level structure (multiple stages per level)
- Difficulty scaling (faster, more enemies)
- Level transitions with refuel screen
- Score multiplier per level

### 4.4 Scoring System
- Points per enemy type
- Bonus for completing levels
- High score tracking
- Persistent high score storage

### 4.5 Game States
- MainMenu
- Playing
- Paused
- LevelComplete
- GameOver

---

## Phase 5: User Interface

### 5.1 Main Menu
- Game title with animation
- Play button
- Settings button
- High scores display
- Credits/About

### 5.2 In-Game HUD
- Lives counter
- Bomb counter
- Fuel gauge
- Current score
- Current level/stage
- Pause button

### 5.3 Pause Menu
- Resume button
- Settings access
- Quit to main menu

### 5.4 Game Over Screen
- Final score display
- High score notification
- Retry button
- Main menu button

### 5.5 Settings Screen
- Sound effects toggle
- Music toggle
- Vibration toggle
- Control type selection (joystick/swipe)
- Difficulty level

---

## Phase 6: Audio & Visual Polish

### 6.1 Sound Effects
- Laser shooting
- Bomb dropping
- Explosion
- Enemy hit
- Player death
- Level complete
- Fuel warning
- Button clicks

### 6.2 Background Music
- Main menu theme
- Gameplay music (looping)
- Level complete jingle
- Game over theme

### 6.3 Visual Effects
- Bubble particles (ambient)
- Explosion animations
- Water ripple effects
- Damage flash
- Power-up glow effects
- Trail effects for submarine

### 6.4 Animations
- Submarine bobbing animation
- Enemy swim animations
- Death animation sequence
- UI transitions

---

## Phase 7: Mobile Optimizations

### 7.1 Performance
- Object pooling for projectiles and enemies
- Efficient sprite rendering
- Memory management for long sessions
- Frame rate optimization

### 7.2 Controls
- Touch input responsiveness
- Virtual joystick implementation
- Gesture recognition (swipe for quick dodge)
- Haptic feedback on actions

### 7.3 Save System
- Auto-save on exit
- Save game state for resume
- High score persistence
- Settings persistence

---

## Phase 8: Testing & Quality

### 8.1 Unit Tests
- Game state management
- Collision detection
- Score calculation
- Fuel consumption

### 8.2 Widget Tests
- Menu screens
- HUD components
- Settings functionality

### 8.3 Integration Tests
- Full gameplay loop
- Level progression
- Save/load functionality

### 8.4 Manual Testing Checklist
- All enemy types spawn correctly
- Collision detection accuracy
- Fuel depletion rate
- All UI elements functional
- Audio plays correctly
- Settings persist across sessions

---

## Phase 9: Deployment Preparation

### 9.1 Assets
- Create or acquire sprite assets
- Create or acquire audio assets
- Optimize asset sizes
- Create app icons

### 9.2 Platform Configuration
- Android manifest setup
- iOS Info.plist setup
- App signing configuration

### 9.3 Store Preparation
- Screenshots for store listing
- App description
- Privacy policy

---

## Technical Specifications

### Target Platforms
- Android (API 21+)
- iOS (12.0+)

### Performance Targets
- 60 FPS on mid-range devices
- Startup time < 3 seconds
- Memory usage < 150MB

### Key Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  flame: ^1.15.0
  flame_audio: ^2.1.0
  flame_parallax: ^1.0.0
  shared_preferences: ^2.2.2
  flutter_riverpod: ^2.4.9
  google_fonts: ^6.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1
  test: ^1.24.9
```

---

## Estimated Timeline

| Phase | Duration | Priority |
|-------|----------|----------|
| Phase 1: Setup | 1 day | High |
| Phase 2: Core Engine | 3-4 days | High |
| Phase 3: Enemies | 2-3 days | High |
| Phase 4: Game Mechanics | 2-3 days | High |
| Phase 5: UI | 2 days | Medium |
| Phase 6: Polish | 2-3 days | Medium |
| Phase 7: Optimization | 1-2 days | Medium |
| Phase 8: Testing | 2 days | High |
| Phase 9: Deployment | 1 day | Low |

**Total Estimated: 16-21 days**

---

## Success Criteria

- [ ] Player can control submarine smoothly
- [ ] All weapons function correctly
- [ ] At least 3 enemy types implemented
- [ ] Level progression works
- [ ] Score and high score tracking functional
- [ ] Game saves state correctly
- [ ] No critical bugs
- [ ] Runs at 60 FPS on target devices
