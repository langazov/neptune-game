class GameConstants {
  static const double gameWidth = 480.0;
  static const double gameHeight = 720.0;

  static const int startingLives = 5;
  static const int startingBombs = 20;
  static const double startingFuel = 100.0;
  static const double fuelDepletionRate = 0.5;

  static const double playerSpeed = 200.0;
  static const double laserSpeed = 400.0;
  static const double bombSpeed = 250.0;
  static const double scrollSpeed = 100.0;

  static const double laserCooldown = 0.2;
  static const double bombCooldown = 0.3;

  static const double invincibilityDuration = 2.0;

  static const int sharkPoints = 100;
  static const int jellyfishPoints = 150;
  static const int eelPoints = 200;

  static const double spawnInterval = 2.0;
  static const double minSpawnInterval = 0.5;

  static const double terrainSegmentWidth = 60.0;
  static const double terrainVariation = 30.0;
}

class Colors {
  static const int waterBackground = 0xFF0A1628;
  static const int waterDeep = 0xFF051020;
  static const int terrain = 0xFF1A3A5C;
  static const int player = 0xFF00FF88;
  static const int laser = 0xFF00FFFF;
  static const int bomb = 0xFFFF6600;
  static const int enemy = 0xFFFF3366;
  static const int ui = 0xFFFFFFFF;
  static const int fuelGauge = 0xFF00FF00;
  static const int fuelWarning = 0xFFFF0000;
}
