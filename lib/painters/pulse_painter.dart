import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class PulsePainter extends CustomPainter {
  final double t;
  final double radius;

  PulsePainter(this.t, this.radius);

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    for (final phase in [0.0, 0.5]) {
      final p = (t + phase) % 1.0;
      canvas.drawCircle(
        c,
        radius + 16 * p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5 * (1 - p) + 0.5
          ..color = AppColors.redBright.withValues(alpha: 0.55 * (1 - p)),
      );
    }
  }

  @override
  bool shouldRepaint(PulsePainter old) => old.t != t;
}
