import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/rim_ellipse.dart';
import 'package:moni_app/core/models/rim_masks.dart';

class LidarRimPainter extends CustomPainter {
  LidarRimPainter(this.t, this.masks) : super(repaint: t);

  final Animation<double> t;
  final RimMasks? masks;

  static const double _frame = 739;

  static const Rect _maskBox = Rect.fromLTWH(90, 593, 586, 276);
  static const _top = RimEllipse(Offset(393, 671), 160, 26, 2.9);
  static const _lower = RimEllipse(Offset(382.7, 779.2), 244.1, 36.3, 3.4);
  static const Color _hot = Color(0xFFFFE3E5);

  static const int _glintLayers = 16;

  @override
  void paint(Canvas canvas, Size size) {
    final m = masks;
    if (m == null) return;
    final phase = t.value * 2 * math.pi;
    final topPulse = 0.5 + 0.5 * math.sin(phase);
    final lowerPulse = 0.5 + 0.5 * math.sin(phase - math.pi * 0.6);

    canvas.save();
    canvas.scale(size.width / _frame);

    _tint(
      canvas,
      m.halo,
      AppColors.redBright
          .withValues(alpha: 0.25 + 0.35 * (topPulse + lowerPulse) / 2),
    );
    _paintRim(canvas, m.lower, _lower, lowerPulse, -phase + 1.2);
    _paintRim(canvas, m.top, _top, topPulse, phase + 0.4);

    canvas.restore();
  }

  void _paintRim(Canvas canvas, ui.Image mask, RimEllipse rim, double pulse,
      double glint) {
    _tint(
      canvas,
      mask,
      Color.lerp(const Color(0xFFFF5A62), _hot, pulse)!
          .withValues(alpha: 0.3 + 0.65 * pulse),
    );
    final glintColour = Colors.white.withValues(alpha: 0.09);
    for (var i = 0; i < _glintLayers; i++) {
      canvas.save();
      canvas.clipPath(_wedge(rim, glint, 0.9 * (1 - i / _glintLayers) + 0.04));
      _tint(canvas, mask, glintColour);
      canvas.restore();
    }
  }

  Path _wedge(RimEllipse rim, double at, double halfWidth) {
    final tilt = rim.tiltDeg * math.pi / 180;
    final path = Path()..moveTo(rim.centre.dx, rim.centre.dy);
    const steps = 12;
    for (var i = 0; i <= steps; i++) {
      final a = at - halfWidth + 2 * halfWidth * i / steps;
      final x = math.cos(a) * rim.rx * 1.6;
      final y = math.sin(a) * rim.ry * 1.6;
      path.lineTo(
        rim.centre.dx + x * math.cos(tilt) - y * math.sin(tilt),
        rim.centre.dy + x * math.sin(tilt) + y * math.cos(tilt),
      );
    }
    return path..close();
  }

  void _tint(Canvas canvas, ui.Image mask, Color color) {
    canvas.drawImageRect(
      mask,
      Rect.fromLTWH(0, 0, mask.width.toDouble(), mask.height.toDouble()),
      _maskBox,
      Paint()
        ..filterQuality = FilterQuality.medium
        ..colorFilter = ColorFilter.mode(color, BlendMode.srcIn),
    );
  }

  @override
  bool shouldRepaint(LidarRimPainter old) => old.t != t || old.masks != masks;
}
