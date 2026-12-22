import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

/// The moving part of the Connecting radar: a sweep that turns around the
/// disc, a bright beam with a pinging target at its tip, and blips that
/// light up as the beam passes them. Drawn in the 1164 px frame of the
/// radar artwork and scaled to the widget size.
class RadarSweepPainter extends CustomPainter {
  RadarSweepPainter(this.t) : super(repaint: t);

  /// 0..1, one full turn.
  final Animation<double> t;

  static const double _frame = 1164;
  static const Offset _centre = Offset(582, 540);
  static const double _radius = 451;
  static const double _startDeg = -42;
  static const double _trailDeg = 58;
  static const List<Offset> _blips = [
    Offset(577, 211),
    Offset(381, 422),
    Offset(199, 767),
    Offset(458, 857),
    Offset(420, 540),
    Offset(465, 539),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / _frame;
    canvas.save();
    canvas.scale(k);

    final angle = (_startDeg + 360 * t.value) * math.pi / 180;
    final trail = _trailDeg * math.pi / 180;
    final disc = Rect.fromCircle(center: _centre, radius: _radius);

    _paintTrail(canvas, disc, angle, trail);
    _paintBlips(canvas, angle);
    _paintBeam(canvas, angle);

    canvas.restore();
  }

  void _paintTrail(Canvas canvas, Rect disc, double angle, double trail) {
    canvas.saveLayer(disc, Paint());
    final wedge = Path()
      ..moveTo(_centre.dx, _centre.dy)
      ..arcTo(disc, angle - trail, trail, false)
      ..close();
    canvas.drawPath(
      wedge,
      Paint()
        ..shader = SweepGradient(
          endAngle: trail,
          colors: [
            AppColors.redBright.withValues(alpha: 0),
            AppColors.redBright.withValues(alpha: 0.25),
            AppColors.redBright.withValues(alpha: 0.85),
          ],
          stops: const [0, 0.6, 1],
          tileMode: TileMode.decal,
          transform: GradientRotation(angle - trail),
        ).createShader(disc),
    );
    canvas.drawRect(
      disc,
      Paint()
        ..blendMode = BlendMode.dstIn
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: 0.15),
            Colors.white.withValues(alpha: 0.7),
            Colors.white,
          ],
          stops: const [0, 0.55, 1],
        ).createShader(disc),
    );
    canvas.restore();
  }

  void _paintBeam(Canvas canvas, double angle) {
    final tip = _centre + Offset(math.cos(angle), math.sin(angle)) * _radius;
    canvas.drawLine(
      _centre,
      tip,
      Paint()
        ..color = AppColors.redBright.withValues(alpha: 0.45)
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawLine(
      _centre,
      tip,
      Paint()
        ..color = AppColors.redBright
        ..strokeWidth = 4.5
        ..strokeCap = StrokeCap.round,
    );

    final ping = (t.value * 3) % 1;
    for (final phase in [ping, (ping + 0.5) % 1]) {
      canvas.drawCircle(
        tip,
        18 + 42 * phase,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = AppColors.redBright.withValues(alpha: 0.35 * (1 - phase)),
      );
    }
    canvas.drawCircle(
      tip,
      20,
      Paint()
        ..color = AppColors.redBright.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );
    canvas.drawCircle(tip, 17, Paint()..color = AppColors.redBright);
    canvas.drawCircle(tip, 8.5, Paint()..color = Colors.white);

    canvas.drawCircle(
      _centre,
      34,
      Paint()
        ..color = AppColors.redBright.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16),
    );
    canvas.drawCircle(_centre, 17, Paint()..color = AppColors.redBright);
  }

  void _paintBlips(Canvas canvas, double angle) {
    for (final blip in _blips) {
      final d = blip - _centre;
      final behind = _wrap(angle - math.atan2(d.dy, d.dx));
      final glow = math.exp(-behind / 0.9);
      if (glow < 0.02) continue;
      canvas.drawCircle(
        blip,
        26,
        Paint()
          ..color = AppColors.redBright.withValues(alpha: 0.55 * glow)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
      );
      canvas.drawCircle(
        blip,
        16 + 34 * (1 - glow),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = AppColors.redBright.withValues(alpha: 0.5 * glow),
      );
    }
  }

  static double _wrap(double a) {
    const full = 2 * math.pi;
    return ((a % full) + full) % full;
  }

  @override
  bool shouldRepaint(RadarSweepPainter old) => old.t != t;
}
