import 'dart:ui';
import 'package:flame/components.dart';
import '../../../utils/constants.dart';

class Laser extends PositionComponent {
  Laser({required Vector2 position}) : super(position: position) {
    width = 20;
    height = 4;
    anchor = Anchor.center;
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = const Color(Colors.laser);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(-width / 2, -height / 2, width, height),
        const Radius.circular(2),
      ),
      paint,
    );

    final glowPaint = Paint()
      ..color = const Color(0x6600FFFF)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(-width / 2 - 2, -height / 2 - 2, width + 4, height + 4),
        const Radius.circular(3),
      ),
      glowPaint,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    position.x += GameConstants.laserSpeed * dt;

    if (position.x > GameConstants.gameWidth + width) {
      removeFromParent();
    }
  }
}
