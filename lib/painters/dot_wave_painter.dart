import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class DotWavePainter extends CustomPainter {
  DotWavePainter(
    this.t, {
    this.centerX,
    this.turns = 1,
    this.intensity = 1,
    this.rows = 22,
    this.cols = 26,
  }) : super(repaint: t);

  final Animation<double> t;

  final double? centerX;
  final double turns;
  final double intensity;
  final int rows;
  final int cols;

  static const double _cx = 183.5;
  static const double _floor = 700;

  @override
  void paint(Canvas canvas, Size size) {
    final phase = t.value * 2 * math.pi;
    final paint = Paint()..isAntiAlias = true;
    final fill = centerX != null;
    final cx = fill ? size.width * centerX! : _cx;
    final floor = fill ? size.height * 0.96 : _floor;
    final sx = fill ? math.max(cx, size.width - cx) / 235 : 1.0;
    final sy = fill ? size.height * 0.92 / 480 : 1.0;
    final dotScale =
        (fill ? (sx + sy) / 2 : 1.0) * (1 + 0.25 * (intensity - 1));
    final glow = 1 + 0.35 * (intensity - 1);

    for (final side in const [-1.0, 1.0]) {
      for (var v = 0; v < rows; v++) {
        final q = v / (rows - 1);
        for (var u = 0; u < cols; u++) {
          final p = u / (cols - 1);

          final wave = math.sin(p * 6.5 * turns - phase + q * 2.4 * turns);
          final swell = math.sin(q * 3.0 * turns - phase + p * 1.5);

          final span = 290 + 190 * p;
          final x = cx +
              side * (45 + p * 200) * sx +
              side * swell * 4 * p * sx * intensity;
          final y = floor -
              (q * span + p * p * 30) * sy +
              wave * (3 + 15 * p) * sy * intensity;

          final crest = 0.5 + 0.5 * wave;
          final r = (1.1 + 1.7 * crest) * (0.65 + 0.45 * p) * dotScale;
          final alpha = (0.5 + 0.5 * crest) *
              (0.7 + 0.3 * p) *
              (1 - 0.3 * q) *
              math.min(1.0, 0.45 + q * 3) *
              glow;

          paint.color =
              AppColors.redBright.withValues(alpha: alpha.clamp(0.0, 1.0));
          canvas.drawCircle(Offset(x, y), r, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(DotWavePainter old) =>
      old.t != t ||
      old.centerX != centerX ||
      old.turns != turns ||
      old.intensity != intensity ||
      old.rows != rows ||
      old.cols != cols;
}
