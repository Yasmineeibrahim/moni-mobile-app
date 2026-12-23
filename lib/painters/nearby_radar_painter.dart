import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class NearbyRadarPainter extends CustomPainter {
  final double t;
  NearbyRadarPainter(this.t);

  static const _centre = Offset(178, 168);
  static const _radius = 149.0;
  static const _wedge = 64 * math.pi / 180;
  static const _startBearing = 72.0;

  static const _obstacles = [
    Offset(-69.2, -100.7),
    Offset(40.3, -73.7),
    Offset(83.8, 14.9),
  ];

  static const _points = [
    Offset(-90.2, 26.8),
    Offset(89.8, 29.8),
    Offset(52.3, -78.1),
    Offset(61.3, -75.2),
    Offset(-97.7, 43.3),
    Offset(4.3, 109.3),
  ];

  double _flash(Offset o, double edge) {
    final bearing = math.atan2(o.dx, -o.dy);
    var since = (edge - bearing) % (2 * math.pi);
    if (since < 0) since += 2 * math.pi;
    return math.exp(-since / 1.2);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final edge = (_startBearing * math.pi / 180) + t * 2 * math.pi;
    final edgeAngle = edge - math.pi / 2;
    final rect = Rect.fromCircle(center: _centre, radius: _radius);

    final wedge = Path()
      ..moveTo(_centre.dx, _centre.dy)
      ..arcTo(rect, edgeAngle - _wedge, _wedge, false)
      ..close();
    canvas.drawPath(
      wedge,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.redBright.withValues(alpha: 0.06),
            AppColors.redBright.withValues(alpha: 0.22),
            AppColors.redBright.withValues(alpha: 0.42),
          ],
          stops: const [0, 0.55, 1],
        ).createShader(rect),
    );

    final tip = _centre +
        Offset(math.cos(edgeAngle), math.sin(edgeAngle)) * (_radius - 2);
    final from =
        _centre + Offset(math.cos(edgeAngle), math.sin(edgeAngle)) * 26;
    canvas.drawLine(
      from,
      tip,
      Paint()
        ..color = AppColors.redBright.withValues(alpha: 0.35)
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawLine(
      from,
      tip,
      Paint()
        ..color = AppColors.redBright
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round,
    );

    for (final o in _obstacles) {
      final p = _centre + o;
      final f = _flash(o, edge);
      canvas.drawCircle(
          p,
          12 + 3 * f,
          Paint()
            ..color = AppColors.redBright.withValues(alpha: 0.14 + 0.16 * f));
      canvas.drawCircle(
          p,
          12 + 3 * f,
          Paint()
            ..color = AppColors.redBright.withValues(alpha: 0.35 + 0.3 * f)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2);
      canvas.drawCircle(
          p,
          5.5,
          Paint()
            ..color = AppColors.redBright.withValues(alpha: 0.35 * (0.5 + f))
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3));
      canvas.drawCircle(p, 4.2, Paint()..color = AppColors.redBright);
    }

    for (final o in _points) {
      final f = _flash(o, edge);
      canvas.drawCircle(
          _centre + o,
          2.6,
          Paint()
            ..color = AppColors.redBright.withValues(alpha: 0.75 + 0.25 * f));
    }
  }

  @override
  bool shouldRepaint(NearbyRadarPainter old) => old.t != t;
}
