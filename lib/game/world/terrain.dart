import 'dart:math';
import 'dart:ui';
import 'package:flame/components.dart';
import '../../utils/constants.dart';

class Terrain extends PositionComponent {
  double scrollSpeed = GameConstants.scrollSpeed;
  double _scrollOffset = 0;

  final List<double> _topHeights = [];
  final List<double> _bottomHeights = [];

  static const double _segmentWidth = GameConstants.terrainSegmentWidth;
  static const int _segmentsNeeded = 10;

  final Random _random = Random();

  Terrain() {
    _generateTerrain();
  }

  void _generateTerrain() {
    _topHeights.clear();
    _bottomHeights.clear();

    double topHeight = 40;
    double bottomHeight = 40;

    for (int i = 0; i < _segmentsNeeded + 5; i++) {
      _topHeights.add(topHeight);
      _bottomHeights.add(bottomHeight);

      topHeight +=
          (_random.nextDouble() - 0.5) * GameConstants.terrainVariation;
      topHeight = topHeight.clamp(20.0, 100.0);

      bottomHeight +=
          (_random.nextDouble() - 0.5) * GameConstants.terrainVariation;
      bottomHeight = bottomHeight.clamp(20.0, 100.0);
    }
  }

  @override
  void render(Canvas canvas) {
    final terrainPaint = Paint()..color = const Color(Colors.terrain);
    final highlightPaint = Paint()..color = const Color(0xFF2A5A8C);

    final topPath = Path();
    topPath.moveTo(-_segmentWidth, 0);

    for (int i = 0; i < _topHeights.length; i++) {
      final x = (i - 1) * _segmentWidth - (_scrollOffset % _segmentWidth);
      final y = _topHeights[i];
      topPath.lineTo(x, y);
    }

    topPath.lineTo((_topHeights.length - 1) * _segmentWidth, 0);
    topPath.close();

    canvas.drawPath(topPath, terrainPaint);

    for (int i = 0; i < _topHeights.length - 1; i++) {
      final x = i * _segmentWidth - (_scrollOffset % _segmentWidth);
      canvas.drawLine(
        Offset(x, _topHeights[i]),
        Offset(x + _segmentWidth, _topHeights[i + 1]),
        highlightPaint,
      );
    }

    final bottomPath = Path();
    bottomPath.moveTo(-_segmentWidth, GameConstants.gameHeight);

    for (int i = 0; i < _bottomHeights.length; i++) {
      final x = (i - 1) * _segmentWidth - (_scrollOffset % _segmentWidth);
      final y = GameConstants.gameHeight - _bottomHeights[i];
      bottomPath.lineTo(x, y);
    }

    bottomPath.lineTo(
      (_bottomHeights.length - 1) * _segmentWidth,
      GameConstants.gameHeight,
    );
    bottomPath.close();

    canvas.drawPath(bottomPath, terrainPaint);

    for (int i = 0; i < _bottomHeights.length - 1; i++) {
      final x = i * _segmentWidth - (_scrollOffset % _segmentWidth);
      canvas.drawLine(
        Offset(x, GameConstants.gameHeight - _bottomHeights[i]),
        Offset(
          x + _segmentWidth,
          GameConstants.gameHeight - _bottomHeights[i + 1],
        ),
        highlightPaint,
      );
    }
  }

  @override
  void update(double dt) {
    _scrollOffset += scrollSpeed * dt;

    if (_scrollOffset >= _segmentWidth) {
      _scrollOffset -= _segmentWidth;
      _topHeights.removeAt(0);
      _bottomHeights.removeAt(0);

      final lastTop = _topHeights.last;
      final lastBottom = _bottomHeights.last;

      double newTop =
          lastTop +
          (_random.nextDouble() - 0.5) * GameConstants.terrainVariation;
      _topHeights.add(newTop.clamp(20.0, 100.0));

      double newBottom =
          lastBottom +
          (_random.nextDouble() - 0.5) * GameConstants.terrainVariation;
      _bottomHeights.add(newBottom.clamp(20.0, 100.0));
    }
  }

  double getTopHeightAt(double x) {
    final index = ((x + _scrollOffset) / _segmentWidth).floor();
    if (index < 0 || index >= _topHeights.length) return 40;
    return _topHeights[index];
  }

  double getBottomHeightAt(double x) {
    final index = ((x + _scrollOffset) / _segmentWidth).floor();
    if (index < 0 || index >= _bottomHeights.length) return 40;
    return _bottomHeights[index];
  }

  void reset() {
    _scrollOffset = 0;
    _generateTerrain();
  }
}
