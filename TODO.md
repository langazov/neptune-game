# Neptune Game - TODO List

**Progress: 73% complete (44/60 tasks)**

---

## ✅ Completed (44/60)

### Phase 1: Project Setup
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 1.1 | Create Flutter project with 'flutter create neptune_game' | high | ✅ |
| 1.2 | Configure pubspec.yaml with all dependencies (flame, flame_audio, shared_preferences, riverpod) | high | ✅ |
| 1.3 | Create folder structure (game/, screens/, widgets/, models/, utils/, services/) | high | ✅ |
| 1.4 | Create assets/ folder structure (images/, audio/, fonts/) | high | ✅ |
| 1.5 | Create constants.dart with game configuration values | medium | ✅ |
| 1.6 | Create assets.dart with asset path constants | medium | ✅ |

### Phase 2: Core Game Engine
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 2.1 | Create NeptuneGame class extending FlameGame | high | ✅ |
| 2.2 | Configure game viewport and camera for mobile | high | ✅ |
| 2.3 | Create Submarine component with SpriteComponent | high | ✅ |
| 2.4 | Implement 4-directional movement for submarine | high | ✅ |
| 2.5 | Create virtual joystick for mobile controls | high | ✅ |
| 2.6 | Add swipe/touch controls alternative | medium | ✅ |
| 2.7 | Create Laser component (horizontal projectile) | high | ✅ |
| 2.8 | Create Bomb component (vertical projectile) | high | ✅ |
| 2.9 | Implement weapon firing logic | high | ✅ |
| 2.10 | Create parallax background system | high | ✅ |
| 2.11 | Implement auto-scrolling world | high | ✅ |

### Phase 3: Enemies & Environment
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 3.1 | Create BaseEnemy abstract class | high | ✅ |
| 3.2 | Implement Shark enemy with horizontal movement | high | ✅ |
| 3.3 | Implement Jellyfish enemy with floating pattern | high | ✅ |
| 3.5 | Create SpawnManager for enemy spawning logic | high | ✅ |
| 3.6 | Create Terrain component with procedural generation | high | ✅ |

### Phase 4: Game Mechanics
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 4.1 | Implement CollisionManager with hitbox detection | high | ✅ |
| 4.2 | Create Lives system (start with 5) | high | ✅ |
| 4.3 | Implement death and respawn logic with invincibility | high | ✅ |
| 4.4 | Create Fuel system with depleting gauge | high | ✅ |
| 4.5 | Implement game over on fuel depletion | high | ✅ |
| 4.6 | Create Scoring system with enemy point values | high | ✅ |
| 4.7 | Implement GameState model with all states (menu, playing, paused, gameover) | high | ✅ |
| 4.8 | Create Level model and progression logic | high | ✅ |

### Phase 5: User Interface
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 5.1 | Create MainMenuScreen with Play/Settings/High Scores buttons | high | ✅ |
| 5.2 | Create HUD widget (lives, bombs, fuel, score display) | high | ✅ |
| 5.3 | Create PauseMenu overlay | medium | ✅ |
| 5.4 | Create GameOverScreen with score and retry option | high | ✅ |

### Phase 6: Assets & Visual Effects
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 6.1 | Create placeholder sprite assets for submarine | high | ✅ |
| 6.2 | Create placeholder sprite assets for enemies | high | ✅ |
| 6.3 | Create placeholder terrain/background assets | high | ✅ |
| 6.4 | Add laser and bomb visual effects | medium | ✅ |
| 6.6 | Add ambient bubble particle effects | low | ✅ |

### Phase 8: Services
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 8.1 | Create StorageService for high score persistence | high | ✅ |

---

## ⏳ Pending (16/60)

### Phase 3: Enemies & Environment
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 3.4 | Implement additional enemy type (Eel/Anglerfish) | medium | ⏳ |
| 3.7 | Implement underground cave sections | medium | ⏳ |

### Phase 4: Game Mechanics
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 4.9 | Implement level transition with refuel | medium | ⏳ |

### Phase 5: User Interface
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 5.5 | Create SettingsScreen (sound, music, controls, difficulty) | medium | ⏳ |

### Phase 6: Assets & Visual Effects
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 6.5 | Add explosion particle effects | medium | ⏳ |

### Phase 7: Audio
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 7.1 | Create AudioManager for sound effects | medium | ⏳ |
| 7.2 | Add sound effects (shoot, explosion, death, etc.) | medium | ⏳ |
| 7.3 | Add background music | low | ⏳ |

### Phase 8: Services
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 8.2 | Implement SettingsService for preferences persistence | medium | ⏳ |
| 8.3 | Add haptic feedback on player actions | low | ⏳ |

### Phase 9: Optimization
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 9.1 | Implement object pooling for projectiles | medium | ⏳ |
| 9.2 | Implement object pooling for enemies | medium | ⏳ |
| 9.3 | Optimize rendering for 60 FPS target | medium | ⏳ |

### Phase 10: Testing
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 10.1 | Write unit tests for GameState | medium | ⏳ |
| 10.2 | Write unit tests for collision detection | medium | ⏳ |
| 10.3 | Write widget tests for menus | low | ⏳ |
| 10.4 | Manual testing: complete gameplay loop | high | ⏳ |
| 10.5 | Fix all critical bugs | high | ⏳ |

### Phase 11: Deployment
| ID | Task | Priority | Status |
|----|------|----------|--------|
| 11.1 | Create app icons for Android/iOS | low | ⏳ |
| 11.2 | Configure Android manifest | medium | ⏳ |
| 11.3 | Configure iOS Info.plist | medium | ⏳ |

---

## How to Run

```bash
# Run on Chrome (web)
flutter run -d chrome

# Run on iOS device
flutter run -d ios

# Run on Android device
flutter run -d android

# Build APK
flutter build apk --release

# Build iOS
flutter build ios --release
```

---

## Project Structure

```
lib/
├── main.dart
├── app.dart
├── game/
│   ├── neptune_game.dart
│   ├── components/
│   │   ├── player/ (submarine, laser, bomb)
│   │   └── enemies/ (shark, jellyfish)
│   ├── world/ (background, terrain)
│   └── managers/ (spawn, collision)
├── screens/ (main_menu, game, pause, game_over)
├── widgets/ (hud, virtual_joystick)
├── models/ (game_state, enemy_data, level_data)
├── utils/ (constants, assets)
└── services/ (storage_service)
```
