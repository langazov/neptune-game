enum EnemyType { shark, jellyfish, eel }

class EnemyData {
  final EnemyType type;
  final int points;
  final double speed;
  final double width;
  final double height;

  const EnemyData({
    required this.type,
    required this.points,
    required this.speed,
    required this.width,
    required this.height,
  });

  static const shark = EnemyData(
    type: EnemyType.shark,
    points: 100,
    speed: 150.0,
    width: 60.0,
    height: 30.0,
  );

  static const jellyfish = EnemyData(
    type: EnemyType.jellyfish,
    points: 150,
    speed: 80.0,
    width: 40.0,
    height: 50.0,
  );

  static const eel = EnemyData(
    type: EnemyType.eel,
    points: 200,
    speed: 120.0,
    width: 80.0,
    height: 20.0,
  );

  static List<EnemyData> get all => [shark, jellyfish, eel];
}
