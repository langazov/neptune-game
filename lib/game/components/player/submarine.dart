import 'dart:ui';
import 'package:flame/components.dart';
import '../../../utils/constants.dart';

class Submarine extends PositionComponent with HasGameReference {
  double _invincibilityTime = 0;
  bool _isInvincible = false;

  Submarine({required Vector2 position}) : super(position: position) {
    width = 50;
    height = 25;
    anchor = Anchor.center;
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint();

    if (_isInvincible && (_invincibilityTime * 10).floor() % 2 == 0) {
      paint.color = const Color(0x80FFFFFF);
    } else {
      paint.color = const Color(Colors.player);
    }

    final path = Path();
    path.moveTo(-width / 2, 0);
    path.lineTo(-width / 3, -height / 2);
    path.lineTo(width / 3, -height / 2);
    path.lineTo(width / 2, 0);
    path.lineTo(width / 3, height / 2);
    path.lineTo(-width / 3, height / 2);
    path.close();

    canvas.drawPath(path, paint);

    final periscopePaint = Paint()..color = const Color(Colors.player);
    canvas.drawRect(Rect.fromLTWH(-5, -height / 2 - 8, 10, 10), periscopePaint);

    final propellerPaint = Paint()..color = const Color(0xFF008855);
    canvas.drawCircle(Offset(-width / 2 - 5, 0), 5, propellerPaint);
  }

  void move(Vector2 direction, double dt) {
    final newX = (position.x + direction.x * GameConstants.playerSpeed * dt)
        .clamp(width / 2 + 10, GameConstants.gameWidth - width / 2 - 10);
    final newY = (position.y + direction.y * GameConstants.playerSpeed * dt)
        .clamp(60.0, GameConstants.gameHeight - 60.0);

    position.setValues(newX, newY);
  }

  void startInvincibility() {
    _isInvincible = true;
    _invincibilityTime = GameConstants.invincibilityDuration;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (_isInvincible) {
      _invincibilityTime -= dt;
      if (_invincibilityTime <= 0) {
        _isInvincible = false;
        _invincibilityTime = 0;
      }
    }
  }

  bool get isInvincible => _isInvincible;

  void reset() {
    position.setValues(80, GameConstants.gameHeight / 2);
    _isInvincible = false;
    _invincibilityTime = 0;
  }
}
