import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class EcgPainter extends CustomPainter {
  final double shift;
  final double dotX;

  EcgPainter({required this.shift, required this.dotX});

  static const cell = 12.0;
  static const period = 144.0;
  static const peakAt = 97.5;
  static const base = 53.5;
  static const _beat = [
    Offset(-72, 0),
    Offset(-68, 0),
    Offset(-62, 3.5),
    Offset(-56, 0),
    Offset(-50, -0.8),
    Offset(-44, 0),
    Offset(-12, 0),
    Offset(-6, -4.5),
    Offset(0, 44.5),
    Offset(15, -25.5),
    Offset(23, 6),
    Offset(31, 8.5),
    Offset(39, 0),
    Offset(72, 0),
  ];

  static double wave(double u) {
    final dx = (u - peakAt + period / 2) % period - period / 2;
    for (var i = 1; i < _beat.length; i++) {
      final a = _beat[i - 1];
      final b = _beat[i];
      if (dx <= b.dx) {
        return lerpDouble(a.dy, b.dy, (dx - a.dx) / (b.dx - a.dx))!;
      }
    }
    return 0;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = const Color(0xFFEAD6DA)
      ..strokeWidth = 1;
    for (var x = 0.5; x <= size.width; x += cell) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var y = 0.5; y <= size.height; y += cell) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final path = Path();
    for (var x = 0.0; x <= size.width; x += 1) {
      final y = base - wave(x + shift);
      x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = AppColors.redBright.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeJoin = StrokeJoin.round
        ..color = AppColors.redBright,
    );

    final v = wave(dotX + shift);
    final dot = Offset(dotX, base - v);
    final beat = (v / 44.5).clamp(0.0, 1.0);
    canvas.drawCircle(
        dot,
        9 + 4 * beat,
        Paint()
          ..color = AppColors.redBright.withValues(alpha: 0.16 + 0.1 * beat));
    canvas.drawCircle(dot, 5.5, Paint()..color = AppColors.white);
    canvas.drawCircle(dot, 4, Paint()..color = AppColors.redBright);
  }

  @override
  bool shouldRepaint(EcgPainter old) => old.shift != shift || old.dotX != dotX;
}
