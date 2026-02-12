import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state_notifier.dart';

class GameOverScreen extends ConsumerWidget {
  final VoidCallback onRetry;
  final VoidCallback onMainMenu;

  const GameOverScreen({
    super.key,
    required this.onRetry,
    required this.onMainMenu,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameStateProvider);
    final isNewHighScore =
        gameState.score >= gameState.highScore && gameState.score > 0;

    return Scaffold(
      backgroundColor: Colors.black.withAlpha(200),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1A3A5C), Color(0xFF0A1628)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.red.withAlpha(150), width: 3),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cancel, size: 60, color: Colors.red),
              const SizedBox(height: 20),
              const Text(
                'GAME OVER',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 30),
              if (isNewHighScore)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.amber.withAlpha(50),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.amber),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.emoji_events, color: Colors.amber, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'NEW HIGH SCORE!',
                        style: TextStyle(
                          color: Colors.amber,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 20),
              _buildScoreRow(
                'FINAL SCORE',
                gameState.score.toString(),
                Colors.cyan,
              ),
              const SizedBox(height: 10),
              _buildScoreRow(
                'HIGH SCORE',
                gameState.highScore.toString(),
                Colors.amber,
              ),
              const SizedBox(height: 30),
              _buildButton('RETRY', Colors.cyan, onRetry),
              const SizedBox(height: 15),
              _buildButton(
                'MAIN MENU',
                Colors.white.withAlpha(200),
                onMainMenu,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$label: ',
          style: const TextStyle(color: Colors.white70, fontSize: 18),
        ),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildButton(String text, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: 180,
      height: 45,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withAlpha(200),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
