import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'game_state.dart';

class GameStateNotifier extends StateNotifier<GameState> {
  GameStateNotifier() : super(const GameState());

  void startGame() {
    state = state.resetForNewGame();
  }

  void pauseGame() {
    if (state.isPlaying) {
      state = state.copyWith(status: GameStateStatus.paused);
    }
  }

  void resumeGame() {
    if (state.isPaused) {
      state = state.copyWith(status: GameStateStatus.playing);
    }
  }

  void addScore(int points) {
    final newScore = state.score + points;
    final newHighScore = newScore > state.highScore
        ? newScore
        : state.highScore;
    state = state.copyWith(score: newScore, highScore: newHighScore);
  }

  void loseLife() {
    final newLives = state.lives - 1;
    if (newLives <= 0) {
      state = state.copyWith(lives: 0, status: GameStateStatus.gameOver);
    } else {
      state = state.copyWith(lives: newLives);
    }
  }

  void setInvincible(bool value) {
    state = state.copyWith(isInvincible: value);
  }

  void useBomb() {
    if (state.bombs > 0) {
      state = state.copyWith(bombs: state.bombs - 1);
    }
  }

  void consumeFuel(double amount) {
    final newFuel = (state.fuel - amount).clamp(0.0, 100.0);
    if (newFuel <= 0) {
      state = state.copyWith(fuel: 0, status: GameStateStatus.gameOver);
    } else {
      state = state.copyWith(fuel: newFuel);
    }
  }

  void completeLevel() {
    state = state.nextLevel().copyWith(status: GameStateStatus.levelComplete);
  }

  void continueToNextLevel() {
    state = state.copyWith(status: GameStateStatus.playing);
  }

  void gameOver() {
    state = state.copyWith(status: GameStateStatus.gameOver);
  }

  void returnToMenu() {
    state = GameState(highScore: state.highScore);
  }
}

final gameStateProvider = StateNotifierProvider<GameStateNotifier, GameState>(
  (ref) => GameStateNotifier(),
);
