import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/contol/cubits/control_state.dart';
import 'package:moni_app/custom widgets/robot_icon.dart';
import 'package:moni_app/painters/nudge_dial_painter.dart';

class NudgeDial extends StatelessWidget {
  final ControlState state;
  final ValueChanged<double> onAngle;

  const NudgeDial({super.key, required this.state, required this.onAngle});

  static const double _size = 277;

  void _drag(Offset p) {
    final dx = p.dx - _size / 2;
    final dy = p.dy - _size / 2;
    if (dx.abs() < 2 && dy.abs() < 2) return;
    onAngle(math.atan2(dx, -dy) * 180 / math.pi);
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 58,
      top: 236,
      width: _size,
      height: _size,
      child: GestureDetector(
        onPanStart: (d) => _drag(d.localPosition),
        onPanUpdate: (d) => _drag(d.localPosition),
        onTapDown: (d) => _drag(d.localPosition),
        child: Stack(
          children: [
            CustomPaint(
              size: const Size(_size, _size),
              painter: NudgeDialPainter(
                  state.angle, state.distanceFraction, state.speedFraction),
            ),
            const Center(child: RobotIcon()),
          ],
        ),
      ),
    );
  }
}
