import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A 3D floor plan turning on a turntable, with red capture zones that glide
/// between rooms and sometimes spread over the whole floor.
///
/// [t] runs 0..1 over [period]: the model turns [turns] times and the zones
/// run through their states [zoneCycles] times in that span, so the loop is
/// seamless.
class RoomModelPainter extends CustomPainter {
  RoomModelPainter(this.t) : super(repaint: t);

  final Animation<double> t;

  static const turns = 5;
  static const zoneCycles = 6;

  static const double _w = 12, _d = 9, _h = 1.4, _wall = 0.18, _slab = 0.28;
  static const double _elevation = 0.68;
  static const double _focal = 46;

  static const _light = Color(0xFFFFFFFF);
  static const _shade = Color(0xFFCFD0D8);
  static const _floor = Color(0xFFF8F8FA);
  static const _zoneTint = Color(0xFFFF8E95);
  static const _zoneLine = Color(0xFFE8141B);

  static final List<_Box> _boxes = _buildWalls();

  static const List<(Rect, Rect, double)> _states = [
    (Rect.fromLTRB(0, 4.5, 4, 9), Rect.fromLTRB(7.5, 0, 12, 3), 1),
    (Rect.fromLTRB(4, 0, 7.5, 4.5), Rect.fromLTRB(7.5, 6, 12, 9), 1),
    (Rect.fromLTRB(0, 0, 12, 9), Rect.fromLTRB(0, 0, 12, 9), 0),
    (Rect.fromLTRB(0, 0, 4, 4.5), Rect.fromLTRB(7.5, 3, 10, 6), 1),
    (Rect.fromLTRB(4, 4.5, 7.5, 9), Rect.fromLTRB(10, 3, 12, 6), 1),
  ];

  static List<_Box> _buildWalls() {
    final segs = <(double, double, double, double)>[
      (0, 0, 12, 0), (0, 9, 12, 9), (0, 0, 0, 9), (12, 0, 12, 9),
      (0, 4.5, 1.6, 4.5), (2.5, 4.5, 7.5, 4.5),
      (4, 0, 4, 2.8), (4, 3.6, 4, 4.5), (4, 4.5, 4, 6.2), (4, 7, 4, 9),
      (7.5, 0, 7.5, 1.8), (7.5, 2.6, 7.5, 5), (7.5, 5.8, 7.5, 9),
      (4, 6.5, 5.2, 6.5), (6, 6.5, 7.5, 6.5),
      (7.5, 3, 9, 3), (9.8, 3, 12, 3),
      (7.5, 6, 8.5, 6), (9.3, 6, 12, 6),
      (10, 3, 10, 4), (10, 4.8, 10, 6),
    ];
    const half = _wall / 2;
    const maxLen = 1.5;
    final boxes = <_Box>[];
    for (final (x0, z0, x1, z1) in segs) {
      final horizontal = z0 == z1;
      final a = horizontal ? x0 : z0;
      final b = horizontal ? x1 : z1;
      final n = ((b - a) / maxLen).ceil();
      for (var i = 0; i < n; i++) {
        final s = a + (b - a) * i / n;
        final e = a + (b - a) * (i + 1) / n;
        boxes.add(horizontal
            ? _Box(s - (i == 0 ? half : 0), z0 - half,
                e + (i == n - 1 ? half : 0), z0 + half, 0, _h)
            : _Box(x0 - half, s - (i == 0 ? half : 0), x0 + half,
                e + (i == n - 1 ? half : 0), 0, _h));
      }
    }
    return boxes;
  }

  static double _smooth(double v) {
    final x = v.clamp(0.0, 1.0);
    return x * x * (3 - 2 * x);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    final yaw = 2 * math.pi * ((v * turns) % 1.0) + 0.5;
    final cy = math.cos(yaw), sy = math.sin(yaw);
    final ce = math.cos(_elevation), se = math.sin(_elevation);
    final scale = size.width / 393 * 23;
    final origin = Offset(size.width / 2, size.height * 0.47);

    (double, double, double) view(double x, double y, double z) {
      final px = x - _w / 2, pz = z - _d / 2;
      final xr = px * cy - pz * sy;
      final zr = px * sy + pz * cy;
      return (xr, y * ce - zr * se, y * se + zr * ce);
    }

    (Offset, double) project(double x, double y, double z) {
      final (vx, vy, vd) = view(x, y, z);
      final k = _focal / (_focal - vd);
      return (origin + Offset(vx * k * scale, -vy * k * scale), vd);
    }

    Offset p(double x, double y, double z) => project(x, y, z).$1;

    final z = (v * zoneCycles % 1.0) * _states.length;
    final idx = z.floor();
    final local = z - idx;
    final prev = _states[(idx - 1 + _states.length) % _states.length];
    final cur = _states[idx];
    final m = _smooth(local / 0.3);
    final zoneA = Rect.lerp(prev.$1, cur.$1, m)!;
    final zoneB = Rect.lerp(prev.$2, cur.$2, m)!;
    final alphaB = prev.$3 + (cur.$3 - prev.$3) * m;
    final breathe = 0.85 + 0.15 * math.sin(2 * math.pi * local);
    final zones = [(zoneA, 1.0), (zoneB, alphaB)];

    final light = [-0.45, 0.8, 0.4];
    final ll = math.sqrt(light.fold(0.0, (s, e) => s + e * e));
    Color shadeFor(double nx, double ny, double nz) {
      final (vx, vy, vd) = (nx * cy - nz * sy, ny * ce - (nx * sy + nz * cy) * se,
          ny * se + (nx * sy + nz * cy) * ce);
      final lam = math.max(0.0,
          (vx * light[0] + vy * light[1] + vd * light[2]) / ll);
      return Color.lerp(_shade, _light, 0.35 + 0.65 * lam)!;
    }

    bool facing(double nx, double ny, double nz) =>
        ny * se + (nx * sy + nz * cy) * ce > 0.001;

    final shadow = Path()
      ..addPolygon([
        p(-0.3, -_slab, -0.3), p(_w + 0.3, -_slab, -0.3),
        p(_w + 0.3, -_slab, _d + 0.3), p(-0.3, -_slab, _d + 0.3),
      ], true);
    canvas.drawPath(
        shadow.shift(Offset(0, 10 * scale / 22)),
        Paint()
          ..color = const Color(0x2A2A2A40)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14));

    void quad(List<(double, double, double)> pts, Color c) {
      canvas.drawPath(
          Path()..addPolygon([for (final q in pts) p(q.$1, q.$2, q.$3)], true),
          Paint()
            ..color = c
            ..isAntiAlias = true);
    }

    final slabSides = <(List<(double, double, double)>, double, double, double)>[
      ([(0, -_slab, _d), (_w, -_slab, _d), (_w, 0, _d), (0, 0, _d)], 0, 0, 1),
      ([(0, -_slab, 0), (_w, -_slab, 0), (_w, 0, 0), (0, 0, 0)], 0, 0, -1),
      ([(_w, -_slab, 0), (_w, -_slab, _d), (_w, 0, _d), (_w, 0, 0)], 1, 0, 0),
      ([(0, -_slab, 0), (0, -_slab, _d), (0, 0, _d), (0, 0, 0)], -1, 0, 0),
    ];
    for (final (pts, nx, ny, nz) in slabSides) {
      if (facing(nx, ny, nz)) quad(pts, shadeFor(nx, ny, nz));
    }
    quad([(0, 0, 0), (_w, 0, 0), (_w, 0, _d), (0, 0, _d)], _floor);

    for (final (r, a) in zones) {
      if (a <= 0.01) continue;
      final path = Path()
        ..addPolygon([
          p(r.left, 0, r.top), p(r.right, 0, r.top),
          p(r.right, 0, r.bottom), p(r.left, 0, r.bottom),
        ], true);
      canvas.drawPath(
          path,
          Paint()
            ..color = const Color(0xFFFF4D57)
                .withValues(alpha: 0.3 * a * breathe));
    }

    final faces = <(double, Path, Color)>[];
    for (final b in _boxes) {
      final cx = (b.x0 + b.x1) / 2, cz = (b.z0 + b.z1) / 2;
      var tint = 0.0;
      for (final (r, a) in zones) {
        final inside = math.min(
            math.min(cx - r.left, r.right - cx),
            math.min(cz - r.top, r.bottom - cz));
        tint = math.max(tint, _smooth((inside + 0.25) / 0.5) * a);
      }
      for (final f in b.faces()) {
        if (!facing(f.nx, f.ny, f.nz)) continue;
        var depth = 0.0;
        final pts = <Offset>[];
        for (final q in f.pts) {
          final (o, d) = project(q.$1, q.$2, q.$3);
          pts.add(o);
          depth += d;
        }
        var c = shadeFor(f.nx, f.ny, f.nz);
        if (f.ny < 0.5) c = Color.lerp(c, _zoneTint, 0.5 * tint * breathe)!;
        faces.add((depth / pts.length, Path()..addPolygon(pts, true), c));
      }
    }
    faces.sort((a, b) => a.$1.compareTo(b.$1));
    final fill = Paint()..isAntiAlias = true;
    for (final (_, path, c) in faces) {
      canvas.drawPath(path, fill..color = c);
    }

    for (final (r, a) in zones) {
      if (a <= 0.01) continue;
      final ring = Path()
        ..addPolygon([
          p(r.left, _h, r.top), p(r.right, _h, r.top),
          p(r.right, _h, r.bottom), p(r.left, _h, r.bottom),
        ], true);
      canvas.drawPath(
          ring,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..color = _zoneLine.withValues(alpha: 0.25 * a * breathe)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4));
      canvas.drawPath(
          ring,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8
            ..strokeJoin = StrokeJoin.round
            ..color = _zoneLine.withValues(alpha: a));
    }
  }

  @override
  bool shouldRepaint(RoomModelPainter old) => old.t != t;
}

class _Face {
  const _Face(this.pts, this.nx, this.ny, this.nz);
  final List<(double, double, double)> pts;
  final double nx, ny, nz;
}

class _Box {
  const _Box(this.x0, this.z0, this.x1, this.z1, this.y0, this.y1);
  final double x0, z0, x1, z1, y0, y1;

  List<_Face> faces() => [
        _Face([(x0, y1, z0), (x1, y1, z0), (x1, y1, z1), (x0, y1, z1)], 0, 1, 0),
        _Face([(x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1)], 0, 0, 1),
        _Face([(x0, y0, z0), (x1, y0, z0), (x1, y1, z0), (x0, y1, z0)], 0, 0, -1),
        _Face([(x1, y0, z0), (x1, y0, z1), (x1, y1, z1), (x1, y1, z0)], 1, 0, 0),
        _Face([(x0, y0, z0), (x0, y0, z1), (x0, y1, z1), (x0, y1, z0)], -1, 0, 0),
      ];
}
