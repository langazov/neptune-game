class Assets {
  static const String imagesPlayer = 'assets/images/player/';
  static const String imagesEnemies = 'assets/images/enemies/';
  static const String imagesTerrain = 'assets/images/terrain/';
  static const String imagesUi = 'assets/images/ui/';
  static const String imagesEffects = 'assets/images/effects/';

  static const String audioSfx = 'assets/audio/sfx/';
  static const String audioMusic = 'assets/audio/music/';

  static String get submarine => '${imagesPlayer}submarine.png';
  static String get submarineMove => '${imagesPlayer}submarine_move.png';

  static String get shark => '${imagesEnemies}shark.png';
  static String get jellyfish => '${imagesEnemies}jellyfish.png';
  static String get eel => '${imagesEnemies}eel.png';

  static String get terrainTop => '${imagesTerrain}terrain_top.png';
  static String get terrainBottom => '${imagesTerrain}terrain_bottom.png';
  static String get terrainCave => '${imagesTerrain}terrain_cave.png';

  static String get backgroundWater => '${imagesTerrain}background_water.png';

  static String get laser => '${imagesEffects}laser.png';
  static String get explosion => '${imagesEffects}explosion.png';
  static String get bubble => '${imagesEffects}bubble.png';

  static String get sfxLaser => '${audioSfx}laser.wav';
  static String get sfxBomb => '${audioSfx}bomb.wav';
  static String get sfxExplosion => '${audioSfx}explosion.wav';
  static String get sfxDeath => '${audioSfx}death.wav';
  static String get sfxLevelComplete => '${audioSfx}level_complete.wav';

  static String get musicGameplay => '${audioMusic}gameplay.mp3';
  static String get musicMenu => '${audioMusic}menu.mp3';
}
