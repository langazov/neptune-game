import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state_notifier.dart';

class VirtualJoystick extends StatefulWidget {
  final Function(bool up, bool down, bool left, bool right) onMove;
  final Function(bool laser, bool bomb) onFire;

  const VirtualJoystick({
    super.key,
    required this.onMove,
    required this.onFire,
  });

  @override
  State<VirtualJoystick> createState() => _VirtualJoystickState();
}

class _VirtualJoystickState extends State<VirtualJoystick> {
  bool _moveUp = false;
  bool _moveDown = false;
  bool _moveLeft = false;
  bool _moveRight = false;
  bool _fireLaser = false;
  bool _dropBomb = false;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [_buildDpad(), _buildFuelGauge(), _buildFireButtons()],
        ),
      ),
    );
  }

  Widget _buildDpad() {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(100),
        borderRadius: BorderRadius.circular(70),
      ),
      child: Stack(
        children: [
          _buildDpadButton(
            icon: Icons.arrow_upward,
            top: 5,
            left: 50,
            onPressed: () => _setMove(up: true),
            onReleased: () => _setMove(up: false),
          ),
          _buildDpadButton(
            icon: Icons.arrow_downward,
            bottom: 5,
            left: 50,
            onPressed: () => _setMove(down: true),
            onReleased: () => _setMove(down: false),
          ),
          _buildDpadButton(
            icon: Icons.arrow_back,
            left: 5,
            top: 50,
            onPressed: () => _setMove(left: true),
            onReleased: () => _setMove(left: false),
          ),
          _buildDpadButton(
            icon: Icons.arrow_forward,
            right: 5,
            top: 50,
            onPressed: () => _setMove(right: true),
            onReleased: () => _setMove(right: false),
          ),
        ],
      ),
    );
  }

  Widget _buildDpadButton({
    required IconData icon,
    double? top,
    double? bottom,
    double? left,
    double? right,
    required VoidCallback onPressed,
    required VoidCallback onReleased,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: GestureDetector(
        onTapDown: (_) => onPressed(),
        onTapUp: (_) => onReleased(),
        onTapCancel: onReleased,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.cyan.withAlpha(150),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }

  Widget _buildFireButtons() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTapDown: (_) => _setFire(laser: true),
          onTapUp: (_) => _setFire(laser: false),
          onTapCancel: () => _setFire(laser: false),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.cyan.withAlpha(150),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Center(
              child: Text(
                'LASER',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTapDown: (_) => _setFire(bomb: true),
          onTapUp: (_) => _setFire(bomb: false),
          onTapCancel: () => _setFire(bomb: false),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.orange.withAlpha(150),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Center(
              child: Text(
                'BOMB',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFuelGauge() {
    return Consumer(
      builder: (context, ref, child) {
        final gameState = ref.watch(gameStateProvider);
        final isLow = gameState.fuel < 25;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'FUEL',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: 80,
              height: 10,
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.white24),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: gameState.fuel / 100,
                child: Container(
                  decoration: BoxDecoration(
                    color: isLow ? Colors.red : Colors.green,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _setMove({bool? up, bool? down, bool? left, bool? right}) {
    setState(() {
      if (up != null) _moveUp = up;
      if (down != null) _moveDown = down;
      if (left != null) _moveLeft = left;
      if (right != null) _moveRight = right;
    });
    widget.onMove(_moveUp, _moveDown, _moveLeft, _moveRight);
  }

  void _setFire({bool? laser, bool? bomb}) {
    setState(() {
      if (laser != null) _fireLaser = laser;
      if (bomb != null) _dropBomb = bomb;
    });
    widget.onFire(_fireLaser, _dropBomb);
  }
}
