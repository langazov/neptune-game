import 'dart:math';
import 'dart:ui';
import 'package:flame/components.dart';

class Jellyfish extends PositionComponent {
  final double speed;
  double _pulseTime = 0;
  double _pulseSpeed = 3;
  double _startY;

  Jellyfish({required Vector2 position, this.speed = 80.0})
    : _startY = position.y,
      super(position: position) {
    width = 40;
    height = 50;
    anchor = Anchor.center;
  }

  @override
  void render(Canvas canvas) {
    final pulse = 1 + sin(_pulseTime * _pulseSpeed) * 0.1;
    final paint = Paint()..color = const Color(0xFF9966FF).withAlpha(180);

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: width * pulse,
        height: height * 0.6 * pulse,
      ),
      paint,
    );

    final tentaclePaint = Paint()
      ..color = const Color(0xFFCC99FF).withAlpha(150)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (int i = -2; i <= 2; i++) {
      final waveOffset = sin(_pulseTime * 2 + i) * 5;
      canvas.drawLine(
        Offset(i * 6.0, height * 0.25),
        Offset(i * 6.0 + waveOffset, height * 0.5),
        tentaclePaint,
      );
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    _pulseTime += dt;

    position.x -= speed * dt;

    position.y = _startY + sin(_pulseTime * 0.5) * 30;

    if (position.x < -width) {
      removeFromParent();
    }
  }
}
