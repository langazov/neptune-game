import 'dart:math';
import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flutter/material.dart' show Alignment, LinearGradient;
import '../../utils/constants.dart';

class Background extends PositionComponent {
  double scrollSpeed = GameConstants.scrollSpeed;
  double _scrollOffset = 0;

  final List<_Bubble> _bubbles = [];
  final Random _random = Random();

  Background() {
    size = Vector2(GameConstants.gameWidth, GameConstants.gameHeight);

    for (int i = 0; i < 15; i++) {
      _bubbles.add(
        _Bubble(
          x: _random.nextDouble() * GameConstants.gameWidth,
          y: _random.nextDouble() * GameConstants.gameHeight,
          size: _random.nextDouble() * 8 + 2,
          speed: _random.nextDouble() * 20 + 10,
        ),
      );
    }
  }

  @override
  void render(Canvas canvas) {
    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        const Color(Colors.waterBackground),
        const Color(Colors.waterDeep),
      ],
    );

    final rect = Rect.fromLTWH(0, 0, width, height);
    final paint = Paint()..shader = gradient.createShader(rect);

    canvas.drawRect(rect, paint);

    for (final bubble in _bubbles) {
      final bubblePaint = Paint()
        ..color = const Color(0x40FFFFFF)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
      canvas.drawCircle(Offset(bubble.x, bubble.y), bubble.size, bubblePaint);
    }

    final wavePaint = Paint()
      ..color = const Color(0x10FFFFFF)
      ..strokeWidth = 1;

    for (double y = 50; y < height; y += 40) {
      final path = Path();
      path.moveTo(0, y);

      for (double x = 0; x <= width; x += 10) {
        final waveY = y + sin((x + _scrollOffset * 0.5) * 0.02) * 5;
        path.lineTo(x, waveY);
      }

      canvas.drawPath(path, wavePaint);
    }
  }

  @override
  void update(double dt) {
    _scrollOffset += scrollSpeed * dt;

    for (final bubble in _bubbles) {
      bubble.y -= bubble.speed * dt;
      bubble.x -= scrollSpeed * 0.3 * dt;

      if (bubble.y < -bubble.size) {
        bubble.y = height + bubble.size;
        bubble.x = _random.nextDouble() * width;
      }
      if (bubble.x < -bubble.size) {
        bubble.x = width + bubble.size;
      }
    }
  }
}

class _Bubble {
  double x;
  double y;
  double size;
  double speed;

  _Bubble({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
  });
}
