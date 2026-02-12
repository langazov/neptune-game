import 'dart:math';
import 'package:flame/components.dart';
import '../../models/enemy_data.dart';
import '../../utils/constants.dart';
import '../neptune_game.dart';
import '../components/enemies/shark.dart';
import '../components/enemies/jellyfish.dart';

class SpawnManager extends Component with HasGameReference<NeptuneGame> {
  @override
  final NeptuneGame game;
  double _timeSinceLastSpawn = 0;
  final double _spawnInterval = GameConstants.spawnInterval;
  final Random _random = Random();

  SpawnManager({required this.game});

  @override
  void update(double dt) {
    super.update(dt);

    final gameState = game.gameState;
    if (!gameState.isPlaying) return;

    _timeSinceLastSpawn += dt;

    final adjustedInterval = (_spawnInterval - (gameState.level - 1) * 0.1)
        .clamp(GameConstants.minSpawnInterval, GameConstants.spawnInterval);

    if (_timeSinceLastSpawn >= adjustedInterval) {
      _spawnEnemy();
      _timeSinceLastSpawn = 0;
    }
  }

  void _spawnEnemy() {
    final enemyType = _random.nextInt(3);
    final yPos = _random.nextDouble() * (GameConstants.gameHeight - 200) + 100;

    final speedMultiplier = 1 + (game.gameState.level - 1) * 0.1;

    PositionComponent enemy;
    switch (enemyType) {
      case 0:
        final data = EnemyData.shark;
        enemy = Shark(
          position: Vector2(GameConstants.gameWidth + 60, yPos),
          speed: data.speed * speedMultiplier,
        );
        break;
      case 1:
        final data = EnemyData.jellyfish;
        enemy = Jellyfish(
          position: Vector2(GameConstants.gameWidth + 40, yPos),
          speed: data.speed * speedMultiplier,
        );
        break;
      case 2:
        final data = EnemyData.shark;
        enemy = Shark(
          position: Vector2(GameConstants.gameWidth + 60, yPos),
          speed: data.speed * speedMultiplier * 1.2,
        );
        break;
      default:
        final data = EnemyData.shark;
        enemy = Shark(
          position: Vector2(GameConstants.gameWidth + 60, yPos),
          speed: data.speed * speedMultiplier,
        );
    }

    game.add(enemy);
  }

  void reset() {
    _timeSinceLastSpawn = 0;
  }
}
