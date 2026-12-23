import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class NudgeDialPainter extends CustomPainter {
  final double angle;
  final double distance;
  final double speed;
  NudgeDialPainter(this.angle, this.distance, this.speed);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    const discR = 112.0;

    final tick = Paint()
      ..color = const Color(0xFFD5D5DA)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 120; i++) {
      final a = i * 2 * math.pi / 120;
      final major = i % 10 == 0;
      const r1 = 138.0;
      final r2 = major ? 126.0 : 131.0;
      canvas.drawLine(c + Offset(math.sin(a), -math.cos(a)) * r1,
          c + Offset(math.sin(a), -math.cos(a)) * r2, tick);
    }

    canvas.drawShadow(
        Path()..addOval(Rect.fromCircle(center: c, radius: discR)),
        const Color(0x33000000),
        14,
        false);
    canvas.drawCircle(c, discR, Paint()..color = AppColors.white);
    canvas.drawCircle(
        c,
        discR,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = AppColors.cardBorder
          ..strokeWidth = 1.5);

    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0x40E3101E)
      ..strokeWidth = 1.5;
    canvas.drawCircle(c, 48, ring);
    canvas.drawCircle(c, 80, ring);

    final dot = Paint()..color = const Color(0xFFD0D0D5);
    for (final r in [64.0, 104.0]) {
      final n = (2 * math.pi * r / 8).round();
      for (var i = 0; i < n; i++) {
        final a = i * 2 * math.pi / n;
        canvas.drawCircle(c + Offset(math.sin(a), -math.cos(a)) * r, 1.1, dot);
      }
    }

    final len = 40 + (discR - 48) * distance;
    const sweep = 36 * math.pi / 180;
    final centre = -math.pi / 2 + angle * math.pi / 180;
    final start = centre - sweep / 2;
    final rect = Rect.fromCircle(center: c, radius: len);
    final wedge = Path()
      ..moveTo(c.dx, c.dy)
      ..arcTo(rect, start, sweep, false)
      ..close();
    canvas.drawPath(
        wedge,
        Paint()
          ..color = AppColors.redBright.withValues(alpha: 0.16 + 0.34 * speed));
    canvas.drawPath(
        wedge,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = AppColors.redBright
          ..strokeWidth = 1.5
          ..strokeJoin = StrokeJoin.round);

    final h = c + Offset(math.cos(start), math.sin(start)) * len;
    canvas.drawCircle(h, 8, Paint()..color = AppColors.white);
    canvas.drawCircle(
        h,
        8,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = AppColors.redBright
          ..strokeWidth = 2.5);

    final chev = Paint()
      ..style = PaintingStyle.stroke
      ..color = AppColors.redBright
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final y in [c.dy - 96, c.dy - 86]) {
      canvas.drawPath(
          Path()
            ..moveTo(c.dx - 7, y + 4)
            ..lineTo(c.dx, y - 3)
            ..lineTo(c.dx + 7, y + 4),
          chev);
    }
  }

  @override
  bool shouldRepaint(NudgeDialPainter old) =>
      old.angle != angle || old.distance != distance || old.speed != speed;
}
