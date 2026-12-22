import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Isometric wireframe on the New Survey card: the base slab builds up layer
/// by layer, the floor grid traces in, then each box draws itself edge by edge.
/// Drawn in card coordinates (338 x 216) and scaled to the given size.
class SurveyWireframePainter extends CustomPainter {
  SurveyWireframePainter(this.t) : super(repaint: t);

  final Animation<double> t;

  static const Size design = Size(338, 216);
  static const Offset _origin = Offset(171.7, 123.7);
  static const double _cos = 0.866;

  static const _slab = _Box(0, 140, 0, 130, -12, 0);
  static const _boxes = [
    _Box(10, 57, 5, 52, 0, 32),
    _Box(66, 96, 14, 42, 0, 18),
    _Box(26, 80, 58, 102, 0, 44),
  ];

  static const _core = Color(0xFFFFB9BE);
  static const _glow = Color(0xFFFF2E3C);

  static Offset _p(double x, double y, double z) =>
      Offset(_origin.dx + _cos * (x + y), _origin.dy + 0.5 * (x - y) - z);

  static double _seg(double v, double a, double b) =>
      ((v - a) / (b - a)).clamp(0.0, 1.0);

  static double _ease(double v) => Curves.easeInOutCubic.transform(v);

  static void _trace(Path path, List<Offset> pts, double p) {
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
    final fade = 1 - _seg(v, 0.9, 0.98);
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
      final layer = _Box(_slab.x0, _slab.x1, _slab.y0, _slab.y1,
          -12 + 4.0 * k, -8 + 4.0 * k);
      final p = _ease(_seg(v, 0.02 + 0.07 * k, 0.14 + 0.07 * k));
      layer.draw(front, back, fills, p, faceAlpha: 0.05);
    }

    final g = _seg(v, 0.22, 0.42);
    const step = 14.0;
    var i = 0;
    for (var x = step; x < _slab.x1; x += step, i++) {
      final p = _ease(_seg(g, i * 0.06, i * 0.06 + 0.45));
      _trace(faint, [_p(x, _slab.y0, 0), _p(x, _slab.y1, 0)], p);
    }
    i = 0;
    for (var y = 13.0; y < _slab.y1; y += 13, i++) {
      final p = _ease(_seg(g, i * 0.06, i * 0.06 + 0.45));
      _trace(faint, [_p(_slab.x0, y, 0), _p(_slab.x1, y, 0)], p);
    }

    for (var b = 0; b < _boxes.length; b++) {
      final start = 0.36 + 0.1 * b;
      final p = _seg(v, start, start + 0.18);
      _boxes[b].draw(front, back, fills, p, faceAlpha: 0.2, grid: faint);
    }

    final scan = _seg(v, 0.74, 0.9);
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
      final a = _p(x, _slab.y0, 0);
      final b = _p(x, _slab.y1, 0);
      final beam = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..shader = ui.Gradient.linear(a, b, [
          _core.withValues(alpha: 0),
          _core.withValues(alpha: 0.9 * pulse * fade),
          _core.withValues(alpha: 0),
        ], [0, 0.5, 1]);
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

class _Box {
  const _Box(this.x0, this.x1, this.y0, this.y1, this.z0, this.z1);

  final double x0, x1, y0, y1, z0, z1;

  Offset _v(double x, double y, double z) => SurveyWireframePainter._p(x, y, z);

  void draw(Path front, Path back, List<(Path, double)> fills, double p,
      {required double faceAlpha, Path? grid}) {
    if (p <= 0) return;
    final s = SurveyWireframePainter._seg;
    final e = SurveyWireframePainter._ease;
    final trace = SurveyWireframePainter._trace;

    final base = e(s(p, 0, 0.3));
    trace(front, [_v(x0, y0, z0), _v(x1, y0, z0), _v(x1, y1, z0)], base);
    trace(back, [_v(x0, y0, z0), _v(x0, y1, z0), _v(x1, y1, z0)], base);

    final rise = e(s(p, 0.25, 0.6));
    if (rise > 0) {
      final z = z0 + (z1 - z0) * rise;
      for (final (x, y) in [(x0, y0), (x1, y0), (x1, y1)]) {
        trace(front, [_v(x, y, z0), _v(x, y, z)], 1);
      }
      trace(back, [_v(x0, y1, z0), _v(x0, y1, z)], 1);
    }

    final top = e(s(p, 0.55, 0.9));
    trace(front, [_v(x0, y0, z1), _v(x1, y0, z1), _v(x1, y1, z1)], top);
    trace(front, [_v(x0, y0, z1), _v(x0, y1, z1), _v(x1, y1, z1)], top);

    final fill = e(s(p, 0.6, 1));
    if (fill > 0) {
      Path quad(List<Offset> q) => Path()..addPolygon(q, true);
      fills.add((
        quad([_v(x0, y0, z1), _v(x1, y0, z1), _v(x1, y1, z1), _v(x0, y1, z1)]),
        faceAlpha * fill * 1.3,
      ));
      fills.add((
        quad([_v(x0, y0, z0), _v(x1, y0, z0), _v(x1, y0, z1), _v(x0, y0, z1)]),
        faceAlpha * fill,
      ));
      fills.add((
        quad([_v(x1, y0, z0), _v(x1, y1, z0), _v(x1, y1, z1), _v(x1, y0, z1)]),
        faceAlpha * fill * 0.7,
      ));
      if (grid != null) {
        const n = 3;
        for (var i = 1; i < n; i++) {
          final f = i / n;
          final x = x0 + (x1 - x0) * f;
          final y = y0 + (y1 - y0) * f;
          final z = z0 + (z1 - z0) * f;
          trace(grid, [_v(x, y0, z1), _v(x, y1, z1)], fill);
          trace(grid, [_v(x0, y, z1), _v(x1, y, z1)], fill);
          trace(grid, [_v(x0, y0, z), _v(x1, y0, z), _v(x1, y1, z)], fill);
          trace(grid, [_v(x, y0, z0), _v(x, y0, z1)], fill);
          trace(grid, [_v(x1, y, z0), _v(x1, y, z1)], fill);
        }
      }
    }
  }
}
