class LevelData {
  final int levelNumber;
  final int stagesPerLevel;
  final double stageDuration;
  final double baseSpawnInterval;
  final double enemySpeedMultiplier;
  final bool hasUndergroundSection;

  const LevelData({
    required this.levelNumber,
    this.stagesPerLevel = 3,
    this.stageDuration = 30.0,
    this.baseSpawnInterval = 2.0,
    this.enemySpeedMultiplier = 1.0,
    this.hasUndergroundSection = false,
  });

  static LevelData fromLevel(int level) {
    return LevelData(
      levelNumber: level,
      stagesPerLevel: 3,
      stageDuration: 30.0 - (level * 2).clamp(0, 15),
      baseSpawnInterval: (2.0 - (level * 0.1)).clamp(0.5, 2.0),
      enemySpeedMultiplier: 1.0 + (level * 0.1),
      hasUndergroundSection: level > 1,
    );
  }
}
