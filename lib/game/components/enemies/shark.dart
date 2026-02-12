import 'dart:math';
import 'dart:ui';
import 'package:flame/components.dart';
import '../../../utils/constants.dart';

class Shark extends PositionComponent {
  final double speed;
  double _amplitude = 20;
  double _frequency = 2;
  double _time = 0;
  double _startY;

  Shark({required Vector2 position, this.speed = 150.0})
    : _startY = position.y,
      super(position: position) {
    width = 60;
    height = 30;
    anchor = Anchor.center;
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = const Color(Colors.enemy);

    final path = Path();
    path.moveTo(-width / 2, 0);
    path.lineTo(-width / 3, -height / 2);
    path.lineTo(width / 2, 0);
    path.lineTo(-width / 3, height / 2);
    path.close();

    canvas.drawPath(path, paint);

    final finPaint = Paint()..color = const Color(0xFFCC2952);
    canvas.drawPath(
      Path()
        ..moveTo(0, -height / 2)
        ..lineTo(-10, -height / 2 - 15)
        ..lineTo(10, -height / 2)
        ..close(),
      finPaint,
    );

    final eyePaint = Paint()..color = const Color(0xFFFFFFFF);
    canvas.drawCircle(Offset(width / 4, -5), 4, eyePaint);
  }

  @override
  void update(double dt) {
    super.update(dt);

    _time += dt;

    position.x -= speed * dt;

    position.y = _startY + sin(_time * _frequency) * _amplitude;

    if (position.x < -width) {
      removeFromParent();
    }
  }
}
