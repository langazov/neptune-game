import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models/game_state_notifier.dart';
import 'screens/main_menu_screen.dart';
import 'screens/game_screen.dart';

class NeptuneApp extends ConsumerWidget {
  const NeptuneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameStateProvider);

    return MaterialApp(
      title: 'Neptune',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.cyan,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: gameState.isPlaying || gameState.isPaused || gameState.isGameOver
          ? const GameScreen()
          : MainMenuScreen(
              onStartGame: () {
                ref.read(gameStateProvider.notifier).startGame();
              },
            ),
    );
  }
}
