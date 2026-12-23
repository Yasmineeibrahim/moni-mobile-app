import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class SpinnerDot extends StatelessWidget {
  final double angle;
  final double facing;
  final double size;

  const SpinnerDot(
      {super.key,
      required this.angle,
      required this.facing,
      required this.size});

  @override
  Widget build(BuildContext context) {
    final front = facing >= 0;
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.rotationZ(angle)
        ..scaleByDouble(1.0, math.max(facing.abs(), 0.12), 1.0, 1.0),
      child: Opacity(
        opacity: 0.35 + 0.65 * facing.abs(),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: const Alignment(-0.3, -0.3),
              colors: front
                  ? const [Color(0xFFFF6A70), AppColors.alertRed]
                  : const [Color(0xFFC21A22), Color(0xFF7A0E14)],
            ),
            boxShadow: [
              if (facing > 0.85)
                const BoxShadow(color: Color(0xAAFF2A33), blurRadius: 10),
            ],
          ),
        ),
      ),
    );
  }
}
