import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:moni_app/core/models/wire_box.dart';

class SurveyWireframePainter extends CustomPainter {
  SurveyWireframePainter(this.t) : super(repaint: t);

  final Animation<double> t;

  static const Size design = Size(338, 216);
  static const Offset _origin = Offset(171.7, 123.7);
  static const double _cos = 0.866;

  static const _slab = WireBox(0, 140, 0, 130, -12, 0);
  static const _boxes = [
    WireBox(10, 57, 5, 52, 0, 32),
    WireBox(66, 96, 14, 42, 0, 18),
    WireBox(26, 80, 58, 102, 0, 44),
  ];

  static const _core = Color(0xFFFFB9BE);
  static const _glow = Color(0xFFFF2E3C);

  static Offset project(double x, double y, double z) =>
      Offset(_origin.dx + _cos * (x + y), _origin.dy + 0.5 * (x - y) - z);

  static double segment(double v, double a, double b) =>
      ((v - a) / (b - a)).clamp(0.0, 1.0);

  static double ease(double v) => Curves.easeInOutCubic.transform(v);

  static void trace(Path path, List<Offset> pts, double p) {
    if (p <= 0 || pts.length < 2) return;
    var total = 0.0;
    for (var i = 1; i < pts.length; i++) {
      total += (pts[i] - pts[i - 1]).distance;
    }
    var left = total * p;
    path.moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length; i++) {
      final len = (pts[i] - pts[i - 1]).distance;
      if (left >= len) {
        path.lineTo(pts[i].dx, pts[i].dy);
        left -= len;
      } else {
        final e = Offset.lerp(pts[i - 1], pts[i], left / len)!;
        path.lineTo(e.dx, e.dy);
        return;
      }
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    final fade = 1 - segment(v, 0.9, 0.98);
    if (fade <= 0) return;

    canvas.save();
    canvas.scale(size.width / design.width, size.height / design.height);
    canvas.clipRRect(RRect.fromRectAndRadius(
        Offset.zero & design, const Radius.circular(24)));

    final front = Path();
    final back = Path();
    final faint = Path();
    final fills = <(Path, double)>[];

    for (var k = 0; k < 3; k++) {
      final layer = WireBox(
          _slab.x0, _slab.x1, _slab.y0, _slab.y1, -12 + 4.0 * k, -8 + 4.0 * k);
      final p = ease(segment(v, 0.02 + 0.07 * k, 0.14 + 0.07 * k));
      layer.draw(front, back, fills, p, faceAlpha: 0.05);
    }

    final g = segment(v, 0.22, 0.42);
    const step = 14.0;
    var i = 0;
    for (var x = step; x < _slab.x1; x += step, i++) {
      final p = ease(segment(g, i * 0.06, i * 0.06 + 0.45));
      trace(faint, [project(x, _slab.y0, 0), project(x, _slab.y1, 0)], p);
    }
    i = 0;
    for (var y = 13.0; y < _slab.y1; y += 13, i++) {
      final p = ease(segment(g, i * 0.06, i * 0.06 + 0.45));
      trace(faint, [project(_slab.x0, y, 0), project(_slab.x1, y, 0)], p);
    }

    for (var b = 0; b < _boxes.length; b++) {
      final start = 0.36 + 0.1 * b;
      final p = segment(v, start, start + 0.18);
      _boxes[b].draw(front, back, fills, p, faceAlpha: 0.2, grid: faint);
    }

    final scan = segment(v, 0.74, 0.9);
    final pulse = math.sin(scan * math.pi);

    for (final (path, a) in fills) {
      canvas.drawPath(
          path,
          Paint()
            ..color = _glow.withValues(alpha: a * fade * (1 + 0.6 * pulse)));
    }

    void stroke(Path path, double alpha, double glowAlpha) {
      canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4
            ..strokeCap = StrokeCap.round
            ..color = _glow.withValues(alpha: glowAlpha * fade)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.5));
      canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.25
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..color = _core.withValues(alpha: alpha * fade));
    }

    stroke(faint, 0.22, 0.0);
    stroke(back, 0.5, 0.3);
    stroke(front, 1.0, 0.7 + 0.3 * pulse);

    if (scan > 0 && scan < 1) {
      final x = _slab.x0 + (_slab.x1 - _slab.x0) * scan;
      final a = project(x, _slab.y0, 0);
      final b = project(x, _slab.y1, 0);
      final beam = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..shader = ui.Gradient.linear(a, b, [
          _core.withValues(alpha: 0),
          _core.withValues(alpha: 0.9 * pulse * fade),
          _core.withValues(alpha: 0),
        ], [
          0,
          0.5,
          1
        ]);
      canvas.drawLine(a, b, beam..strokeWidth = 1.4);
      canvas.drawLine(
          a,
          b,
          Paint()
            ..strokeWidth = 6
            ..strokeCap = StrokeCap.round
            ..color = _glow.withValues(alpha: 0.35 * pulse * fade)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5));
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(SurveyWireframePainter old) => old.t != t;
}
