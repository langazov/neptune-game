enum GameStateStatus { mainMenu, playing, paused, levelComplete, gameOver }

class GameState {
  final GameStateStatus status;
  final int score;
  final int highScore;
  final int lives;
  final int bombs;
  final double fuel;
  final int level;
  final int stage;
  final bool isInvincible;
  final double scrollSpeed;

  const GameState({
    this.status = GameStateStatus.mainMenu,
    this.score = 0,
    this.highScore = 0,
    this.lives = 5,
    this.bombs = 20,
    this.fuel = 100.0,
    this.level = 1,
    this.stage = 1,
    this.isInvincible = false,
    this.scrollSpeed = 100.0,
  });

  GameState copyWith({
    GameStateStatus? status,
    int? score,
    int? highScore,
    int? lives,
    int? bombs,
    double? fuel,
    int? level,
    int? stage,
    bool? isInvincible,
    double? scrollSpeed,
  }) {
    return GameState(
      status: status ?? this.status,
      score: score ?? this.score,
      highScore: highScore ?? this.highScore,
      lives: lives ?? this.lives,
      bombs: bombs ?? this.bombs,
      fuel: fuel ?? this.fuel,
      level: level ?? this.level,
      stage: stage ?? this.stage,
      isInvincible: isInvincible ?? this.isInvincible,
      scrollSpeed: scrollSpeed ?? this.scrollSpeed,
    );
  }

  GameState resetForNewGame() {
    return GameState(highScore: highScore, status: GameStateStatus.playing);
  }

  GameState nextLevel() {
    return copyWith(
      level: level + 1,
      stage: 1,
      bombs: 20,
      fuel: 100.0,
      scrollSpeed: scrollSpeed + 10.0,
    );
  }

  bool get isPlaying => status == GameStateStatus.playing;
  bool get isGameOver => status == GameStateStatus.gameOver;
  bool get isPaused => status == GameStateStatus.paused;
  bool get isFuelLow => fuel < 25.0;
}
