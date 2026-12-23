import 'dart:math' as math;

import 'package:flutter/material.dart';

class RippleRingsPainter extends CustomPainter {
  RippleRingsPainter({
    required this.t,
    required this.center,
    required this.minRadius,
    required this.maxRadius,
    required this.color,
    this.count = 4,
    this.strokeWidth = 1.2,
    this.maxOpacity = 0.5,
    this.dashFrom = 0.6,
    this.dashTo = 0.75,
    this.squash = 1.0,
    this.dashed = true,
  }) : super(repaint: t);

  final Animation<double> t;
  final Offset center;
  final double minRadius;
  final double maxRadius;
  final Color color;
  final int count;
  final double strokeWidth;
  final double maxOpacity;

  final double dashFrom;
  final double dashTo;

  final double squash;

  final bool dashed;

  static const double _dash = 5;
  static const double _gap = 5;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..isAntiAlias = true;

    for (var i = 0; i < count; i++) {
      final life = (t.value + i / count) % 1.0;
      final radius = minRadius + (maxRadius - minRadius) * life;

      final fadeIn = (life / 0.12).clamp(0.0, 1.0);
      final fadeOut = math.pow(1 - life, 1.2).toDouble();
      final opacity = maxOpacity * fadeIn * fadeOut;
      if (opacity <= 0.002) continue;

      final dash = dashed ? _smoothstep(dashFrom, dashTo, life) : 0.0;

      if (dash < 1) {
        paint.color = color.withValues(alpha: opacity * (1 - dash));
        canvas.drawOval(_ring(radius), paint);
      }
      if (dash > 0) {
        paint.color = color.withValues(alpha: opacity * dash);
        _drawDashedCircle(canvas, radius, paint);
      }
    }
  }

  void _drawDashedCircle(Canvas canvas, double radius, Paint paint) {
    final circumference = 2 * math.pi * radius;
    final n = (circumference / (_dash + _gap)).floor();
    if (n == 0) return;
    final step = 2 * math.pi / n;
    final sweep = step * _dash / (_dash + _gap);
    final rect = _ring(radius);
    for (var k = 0; k < n; k++) {
      canvas.drawArc(rect, k * step, sweep, false, paint);
    }
  }

  Rect _ring(double radius) => Rect.fromCenter(
      center: center, width: radius * 2, height: radius * 2 * squash);

  static double _smoothstep(double a, double b, double x) {
    final v = ((x - a) / (b - a)).clamp(0.0, 1.0);
    return v * v * (3 - 2 * v);
  }

  @override
  bool shouldRepaint(RippleRingsPainter old) =>
      old.center != center ||
      old.minRadius != minRadius ||
      old.maxRadius != maxRadius ||
      old.color != color ||
      old.count != count ||
      old.strokeWidth != strokeWidth ||
      old.maxOpacity != maxOpacity ||
      old.dashFrom != dashFrom ||
      old.dashTo != dashTo ||
      old.squash != squash ||
      old.dashed != dashed;
}
