import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../game/neptune_game.dart';
import '../models/game_state_notifier.dart';
import 'game_over_screen.dart';
import 'pause_menu.dart';
import '../widgets/hud.dart';
import '../widgets/virtual_joystick.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  late NeptuneGame _game;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeGame();
    });
  }

  void _initializeGame() {
    final gameStateNotifier = ref.read(gameStateProvider.notifier);
    _game = NeptuneGame(gameStateNotifier: gameStateNotifier);
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameStateProvider);

    return Scaffold(
      body: Stack(
        children: [
          if (_isInitialized)
            GameWidget<NeptuneGame>(
              game: _game,
              overlayBuilderMap: {
                'hud': (context, game) => const HUD(),
                'joystick': (context, game) => VirtualJoystick(
                  onMove: (up, down, left, right) {
                    game.setMovement(up, down, left, right);
                  },
                  onFire: (laser, bomb) {
                    game.setFiring(laser, bomb);
                  },
                ),
              },
            ),
          if (!_isInitialized)
            const Center(child: CircularProgressIndicator(color: Colors.cyan)),
          if (gameState.isPlaying && _isInitialized)
            Positioned(
              top: 40,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  ref.read(gameStateProvider.notifier).pauseGame();
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withAlpha(100),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.pause, color: Colors.white, size: 28),
                ),
              ),
            ),
          if (gameState.isPaused)
            PauseMenu(
              onResume: () {
                ref.read(gameStateProvider.notifier).resumeGame();
              },
              onMainMenu: () {
                ref.read(gameStateProvider.notifier).returnToMenu();
                _game.resetGame();
              },
            ),
          if (gameState.isGameOver)
            GameOverScreen(
              onRetry: () {
                ref.read(gameStateProvider.notifier).startGame();
                _game.resetGame();
              },
              onMainMenu: () {
                ref.read(gameStateProvider.notifier).returnToMenu();
                _game.resetGame();
              },
            ),
        ],
      ),
    );
  }
}
