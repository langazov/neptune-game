import 'dart:async';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show KeyEventResult;
import '../models/game_state.dart';
import '../models/game_state_notifier.dart';
import '../utils/constants.dart';
import 'components/player/submarine.dart';
import 'components/player/laser.dart';
import 'components/player/bomb.dart';
import 'components/enemies/shark.dart';
import 'components/enemies/jellyfish.dart';
import 'world/background.dart';
import 'world/terrain.dart';
import 'managers/spawn_manager.dart';
import 'managers/collision_manager.dart';

class NeptuneGame extends FlameGame
    with
        HasCollisionDetection,
        VerticalDragDetector,
        HorizontalDragDetector,
        KeyboardEvents {
  final GameStateNotifier gameStateNotifier;

  late Submarine submarine;
  late Background background;
  late Terrain terrain;
  late SpawnManager spawnManager;
  late CollisionManager collisionManager;

  double _timeSinceLastLaser = 0;
  double _timeSinceLastBomb = 0;

  bool _moveUp = false;
  bool _moveDown = false;
  bool _moveLeft = false;
  bool _moveRight = false;
  bool _fireLaser = false;
  bool _dropBomb = false;

  // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
  GameState get gameState => gameStateNotifier.state;

  NeptuneGame({required this.gameStateNotifier});

  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    final isKeyDown = event is KeyDownEvent;

    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      _moveUp = isKeyDown;
    } else if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
      _moveDown = isKeyDown;
    } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      _moveLeft = isKeyDown;
    } else if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
      _moveRight = isKeyDown;
    } else if (event.logicalKey == LogicalKeyboardKey.keyZ) {
      _fireLaser = isKeyDown;
    } else if (event.logicalKey == LogicalKeyboardKey.keyX) {
      _dropBomb = isKeyDown;
    }

    return KeyEventResult.handled;
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    camera.viewfinder.visibleGameSize = Vector2(
      GameConstants.gameWidth,
      GameConstants.gameHeight,
    );

    background = Background();
    await add(background);

    terrain = Terrain();
    await add(terrain);

    submarine = Submarine(position: Vector2(80, GameConstants.gameHeight / 2));
    await add(submarine);

    spawnManager = SpawnManager(game: this);
    await add(spawnManager);

    collisionManager = CollisionManager(game: this);
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!gameState.isPlaying) return;

    _updatePlayerMovement(dt);
    _updateWeaponCooldowns(dt);
    _consumeFuel(dt);
    _updateScrollSpeed();

    collisionManager.checkCollisions();

    _checkGameOver();
  }

  void _updatePlayerMovement(double dt) {
    Vector2 direction = Vector2.zero();

    if (_moveUp) direction.y -= 1;
    if (_moveDown) direction.y += 1;
    if (_moveLeft) direction.x -= 1;
    if (_moveRight) direction.x += 1;

    if (direction.length > 0) {
      direction.normalize();
      submarine.move(direction, dt);
    }
  }

  void _updateWeaponCooldowns(double dt) {
    _timeSinceLastLaser += dt;
    _timeSinceLastBomb += dt;

    if (_fireLaser && _timeSinceLastLaser >= GameConstants.laserCooldown) {
      _fireLaserWeapon();
      _timeSinceLastLaser = 0;
    }

    if (_dropBomb &&
        _timeSinceLastBomb >= GameConstants.bombCooldown &&
        gameState.bombs > 0) {
      _dropBombWeapon();
      _timeSinceLastBomb = 0;
    }
  }

  void _fireLaserWeapon() {
    final laser = Laser(
      position: Vector2(
        submarine.position.x + submarine.width / 2,
        submarine.position.y,
      ),
    );
    add(laser);
  }

  void _dropBombWeapon() {
    Future.microtask(() => gameStateNotifier.useBomb());
    final bomb = Bomb(
      position: Vector2(
        submarine.position.x,
        submarine.position.y + submarine.height / 2,
      ),
    );
    add(bomb);
  }

  void _consumeFuel(double dt) {
    Future.microtask(() {
      gameStateNotifier.consumeFuel(GameConstants.fuelDepletionRate * dt);
    });
  }

  void _updateScrollSpeed() {
    background.scrollSpeed = gameState.scrollSpeed;
    terrain.scrollSpeed = gameState.scrollSpeed;
  }

  void _checkGameOver() {
    if (gameState.isGameOver) {
      // Handled by UI
    }
  }

  void setMovement(bool up, bool down, bool left, bool right) {
    _moveUp = up;
    _moveDown = down;
    _moveLeft = left;
    _moveRight = right;
  }

  void setFiring(bool laser, bool bomb) {
    _fireLaser = laser;
    _dropBomb = bomb;
  }

  void onPlayerHit() {
    gameStateNotifier.loseLife();
    if (!gameState.isGameOver) {
      submarine.startInvincibility();
    }
  }

  void onEnemyDestroyed(int points) {
    gameStateNotifier.addScore(points);
  }

  void resetGame() {
    removeAll(
      children.where(
        (c) => c is Laser || c is Bomb || c is Shark || c is Jellyfish,
      ),
    );
    submarine.reset();
    terrain.reset();
    spawnManager.reset();
  }
}
