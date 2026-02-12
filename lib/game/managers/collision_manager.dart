import 'package:flame/components.dart';
import '../components/player/laser.dart';
import '../components/player/bomb.dart';
import '../components/enemies/shark.dart';
import '../components/enemies/jellyfish.dart';
import '../neptune_game.dart';
import '../../utils/constants.dart';

class CollisionManager {
  final NeptuneGame game;

  CollisionManager({required this.game});

  void checkCollisions() {
    if (!game.gameState.isPlaying) return;

    _checkPlayerTerrainCollision();
    _checkPlayerEnemyCollision();
    _checkProjectileEnemyCollision();
  }

  void _checkPlayerTerrainCollision() {
    final submarine = game.submarine;
    final terrain = game.terrain;

    final topHeight = terrain.getTopHeightAt(submarine.position.x);
    final bottomHeight = terrain.getBottomHeightAt(submarine.position.x);

    if (submarine.position.y - submarine.height / 2 < topHeight ||
        submarine.position.y + submarine.height / 2 >
            GameConstants.gameHeight - bottomHeight) {
      if (!submarine.isInvincible) {
        game.onPlayerHit();
      }
    }
  }

  void _checkPlayerEnemyCollision() {
    final submarine = game.submarine;

    if (submarine.isInvincible) return;

    for (final child in game.children) {
      if (child is Shark || child is Jellyfish) {
        final enemy = child as PositionComponent;

        if (_checkOverlap(submarine, enemy)) {
          game.onPlayerHit();
          enemy.removeFromParent();
          break;
        }
      }
    }
  }

  void _checkProjectileEnemyCollision() {
    final projectiles = game.children
        .where((c) => c is Laser || c is Bomb)
        .toList();
    final enemies = game.children
        .where((c) => c is Shark || c is Jellyfish)
        .toList();

    for (final projectile in projectiles) {
      final proj = projectile as PositionComponent;

      for (final enemy in enemies) {
        final enemyComp = enemy as PositionComponent;

        if (_checkOverlap(proj, enemyComp)) {
          int points = 100;
          if (enemy is Shark) points = 100;
          if (enemy is Jellyfish) points = 150;

          game.onEnemyDestroyed(points);
          enemyComp.removeFromParent();
          proj.removeFromParent();
          break;
        }
      }
    }
  }

  bool _checkOverlap(PositionComponent a, PositionComponent b) {
    final aLeft = a.position.x - a.width / 2;
    final aRight = a.position.x + a.width / 2;
    final aTop = a.position.y - a.height / 2;
    final aBottom = a.position.y + a.height / 2;

    final bLeft = b.position.x - b.width / 2;
    final bRight = b.position.x + b.width / 2;
    final bTop = b.position.y - b.height / 2;
    final bBottom = b.position.y + b.height / 2;

    return aLeft < bRight && aRight > bLeft && aTop < bBottom && aBottom > bTop;
  }
}
