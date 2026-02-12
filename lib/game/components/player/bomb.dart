import 'dart:ui';
import 'package:flame/components.dart';
import '../../../utils/constants.dart';

class Bomb extends PositionComponent {
  double _fallTime = 0;

  Bomb({required Vector2 position}) : super(position: position) {
    width = 12;
    height = 16;
    anchor = Anchor.center;
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = const Color(Colors.bomb);

    canvas.drawOval(
      Rect.fromLTWH(-width / 2, -height / 2, width, height),
      paint,
    );

    final highlightPaint = Paint()..color = const Color(0xFFFFAA00);
    canvas.drawCircle(const Offset(-2, -3), 3, highlightPaint);
  }

  @override
  void update(double dt) {
    super.update(dt);

    _fallTime += dt;

    final speed = GameConstants.bombSpeed + (_fallTime * 50);
    position.y += speed * dt;

    position.x -= 20 * dt;

    if (position.y > GameConstants.gameHeight + height) {
      removeFromParent();
    }
  }
}
