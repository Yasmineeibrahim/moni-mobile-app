import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class CameraPainter extends CustomPainter {
  final double t;
  CameraPainter(this.t);

  static const _points = [
    (109.8, 307.8, 1.6),
    (231.8, 309.8, 1.6),
    (127.8, 327.8, 1.6),
    (247.8, 335.8, 1.6),
    (45.8, 339.8, 2.2),
    (213.8, 351.8, 1.6),
    (91.8, 369.8, 1.6),
    (285.8, 373.8, 2.2),
    (65.8, 401.8, 1.6),
    (261.8, 405.8, 2.2),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final white = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.square;

    void corner(double x, double y, double dx, double dy, double len) {
      canvas.drawPath(
        Path()
          ..moveTo(x + dx * len, y)
          ..lineTo(x, y)
          ..lineTo(x, y + dy * len),
        white,
      );
    }

    const inset = 20.0, arm = 27.0;
    corner(inset, inset, 1, 1, arm);
    corner(size.width - inset, inset, -1, 1, arm);
    corner(inset, size.height - inset, 1, -1, arm);
    corner(size.width - inset, size.height - inset, -1, -1, arm);

    const rl = 121.0, rt = 206.0, rr = 217.0, rb = 266.0, ra = 13.0;
    corner(rl, rt, 1, 1, ra);
    corner(rr, rt, -1, 1, ra);
    corner(rl, rb, 1, -1, ra);
    corner(rr, rb, -1, -1, ra);

    const dot = Offset(169, 236);
    canvas.drawCircle(dot, 5.2, Paint()..color = Colors.white);
    canvas.drawCircle(dot, 3.4, Paint()..color = AppColors.redBright);

    const laserY = 271.0;
    final glowStrength = 0.55 + 0.45 * t;
    final fade = LinearGradient(colors: [
      AppColors.alertRed.withValues(alpha: 0),
      AppColors.alertRed,
      AppColors.alertRed,
      AppColors.alertRed.withValues(alpha: 0),
    ], stops: const [
      0,
      0.18,
      0.82,
      1
    ]);
    final rect = Rect.fromLTWH(0, laserY - 10, size.width, 20);
    canvas.drawLine(
      const Offset(0, laserY),
      Offset(size.width, laserY),
      Paint()
        ..shader = fade.createShader(rect)
        ..strokeWidth = 10
        ..color = AppColors.alertRed.withValues(alpha: 0.5 * glowStrength)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6 * glowStrength),
    );
    canvas.drawLine(
      const Offset(0, laserY),
      Offset(size.width, laserY),
      Paint()
        ..shader = fade.createShader(rect)
        ..strokeWidth = 3,
    );

    for (var i = 0; i < _points.length; i++) {
      final (x, y, r) = _points[i];
      final phase = (t + i * 0.37) % 1.0;
      final a = 0.55 + 0.45 * math.sin(phase * math.pi);
      canvas.drawCircle(
        Offset(x, y),
        r * 2.4,
        Paint()
          ..color = AppColors.alertRed.withValues(alpha: 0.25 * a)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );
      canvas.drawCircle(Offset(x, y), r,
          Paint()..color = AppColors.alertRed.withValues(alpha: a));
    }
  }

  @override
  bool shouldRepaint(CameraPainter old) => old.t != t;
}
