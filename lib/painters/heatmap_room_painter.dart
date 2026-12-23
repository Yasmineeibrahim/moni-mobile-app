import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:moni_app/core/models/hot_spot.dart';

class HeatmapRoomPainter extends CustomPainter {
  HeatmapRoomPainter({required this.t, this.gridMask}) : super(repaint: t);

  final Animation<double> t;

  final ui.Image? gridMask;

  static const Size imageSize = Size(1171, 1526);

  static final Float64List _floorM = Float64List.fromList(const [
    123.29447,
    60.769752,
    0,
    -0.011741001,
    -117.00435,
    71.412617,
    0,
    -0.0024879832,
    0,
    0,
    1,
    0,
    541.05891,
    606.96596,
    0,
    1,
  ]);
  static final Float64List _leftWallM = Float64List.fromList(const [
    -120.84728,
    73.666675,
    0,
    -0.0062590857,
    0,
    -150.28455,
    0,
    0,
    0,
    0,
    1,
    0,
    541,
    610.7,
    0,
    1,
  ]);
  static final Float64List _rightWallM = Float64List.fromList(const [
    121.4072,
    63.379107,
    0,
    -0.0092705293,
    0,
    -149.6748,
    0,
    0,
    0,
    0,
    1,
    0,
    541,
    609.2,
    0,
    1,
  ]);

  static Path _poly(List<Offset> pts) => Path()..addPolygon(pts, true);

  static final Path _leftDoor = _poly(const [
    Offset(53, 699),
    Offset(180, 621),
    Offset(180, 856),
    Offset(53, 936),
  ]);
  static final Path _rightDoor = _poly(const [
    Offset(937, 609),
    Offset(990, 581),
    Offset(1200, 690),
    Offset(1200, 1045),
    Offset(1135, 1012),
    Offset(978, 929),
    Offset(937, 907),
  ]);

  static final Path _floorClip = Path.combine(
    PathOperation.difference,
    _poly(const [
      Offset(541, 610),
      Offset(-30, 987.4),
      Offset(-30, 1100),
      Offset(525, 1397),
      Offset(1140, 1003),
      Offset(1140, 936.3),
    ]),
    _rightDoor,
  );
  static final Path _leftWallClip = Path.combine(
    PathOperation.difference,
    _poly(const [
      Offset(541, 610),
      Offset(541, 241),
      Offset(-30, 606.4),
      Offset(-30, 987.4),
    ]),
    _leftDoor,
  );
  static final Path _rightWallClip = Path.combine(
    PathOperation.difference,
    _poly(const [
      Offset(541, 609),
      Offset(541, 241),
      Offset(1200, 583),
      Offset(1200, 969),
    ]),
    _rightDoor,
  );

  static const List<Offset> _path = [
    Offset(0.9, 0.9),
    Offset(0.8, 2.9),
    Offset(2.4, 3.9),
    Offset(3.6, 2.4),
    Offset(3.0, 0.8),
    Offset(1.7, 0.5),
  ];

  static const List<double> _stops = [0, 0.2, 0.42, 0.65, 0.85, 1];
  static const List<Color> _heat = [
    Color(0xF2FFF58C),
    Color(0xEDFFD628),
    Color(0xE0FF8C14),
    Color(0xB8F53C1E),
    Color(0x59E61E28),
    Color(0x00E61E28),
  ];
  static const List<Color> _glow = [
    Color(0xFFFFFFF0),
    Color(0xFFFFF2A8),
    Color(0xE6FFC060),
    Color(0x99FF7A50),
    Color(0x40FF5050),
    Color(0x00FF5050),
  ];

  static const double _radius = 2.8;

  static const double _climb = 1.5;

  static const double _wallCool = 0.6;

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    final spots = [
      HotSpot(_along(v), 0.95 + 0.05 * math.sin(v * 4 * math.pi), 0),
      HotSpot(_along((v + 0.5) % 1), 0.8, 0.45),
    ];

    canvas.save();
    canvas.scale(size.width / imageSize.width, size.height / imageSize.height);
    final bounds = Offset.zero & imageSize;

    _drawHeat(canvas, spots, _heat);

    final mask = gridMask;
    if (mask != null) {
      final pulse = 0.35 + 0.15 * math.sin(v * 8 * math.pi);
      final rec = ui.PictureRecorder();
      final c = Canvas(rec, bounds);
      c.saveLayer(bounds, Paint());
      c.drawRect(
          bounds, Paint()..color = Colors.white.withValues(alpha: pulse));
      _drawHeat(c, spots, _glow);
      c.drawImageRect(
        mask,
        Rect.fromLTWH(0, 0, mask.width.toDouble(), mask.height.toDouble()),
        bounds,
        Paint()
          ..blendMode = BlendMode.dstIn
          ..filterQuality = FilterQuality.medium,
      );
      c.restore();
      final lines = rec.endRecording();

      canvas.saveLayer(
        bounds,
        Paint()
          ..color = const Color(0x99000000)
          ..imageFilter = ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      );
      canvas.drawPicture(lines);
      canvas.restore();
      canvas.saveLayer(bounds, Paint()..color = const Color(0x8C000000));
      canvas.drawPicture(lines);
      canvas.restore();
      lines.dispose();
    }

    canvas.restore();
  }

  void _drawHeat(Canvas canvas, List<HotSpot> spots, List<Color> ramp) {
    final paint = Paint();

    canvas.save();
    canvas.clipPath(_floorClip);
    canvas.transform(_floorM);
    for (final s in spots) {
      _disc(canvas, paint, s.pos, 1, s.cool * _radius, s.strength, ramp);
    }
    canvas.restore();

    for (final left in const [true, false]) {
      canvas.save();
      canvas.clipPath(left ? _leftWallClip : _rightWallClip);
      canvas.transform(left ? _leftWallM : _rightWallM);
      for (final s in spots) {
        final along = left ? s.pos.dy : s.pos.dx;
        final away = left ? s.pos.dx : s.pos.dy;
        final gap = math.sqrt(away * away +
            math.pow(s.cool * _radius, 2) +
            _wallCool * _wallCool);
        _disc(canvas, paint, Offset(along, 0), _climb, gap, s.strength, ramp);
      }
      canvas.restore();
    }
  }

  static void _disc(Canvas canvas, Paint paint, Offset c, double stretchY,
      double gap, double strength, List<Color> ramp) {
    if (gap >= _radius * 0.98) return;
    final r = math.sqrt(_radius * _radius - gap * gap);
    final t0 = gap / _radius;
    final colors = <Color>[_rampAt(ramp, t0)];
    final stops = <double>[0];
    for (var i = 0; i < _stops.length; i++) {
      if (_stops[i] <= t0) continue;
      final rho = math.sqrt(math.pow(_stops[i] * _radius, 2) - gap * gap);
      colors.add(ramp[i]);
      stops.add((rho / r).clamp(0.0, 1.0));
    }
    paint.shader = ui.Gradient.radial(
      Offset.zero,
      r,
      [
        for (final col in colors)
          col.withValues(alpha: (col.a * strength).clamp(0.0, 1.0)),
      ],
      stops,
    );
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.scale(1, stretchY);
    canvas.drawRect(Rect.fromCircle(center: Offset.zero, radius: r), paint);
    canvas.restore();
  }

  static Color _rampAt(List<Color> ramp, double t) {
    for (var i = 1; i < _stops.length; i++) {
      if (t <= _stops[i]) {
        final f = (t - _stops[i - 1]) / (_stops[i] - _stops[i - 1]);
        return Color.lerp(ramp[i - 1], ramp[i], f)!;
      }
    }
    return ramp.last;
  }

  static Offset _along(double u) {
    final n = _path.length;
    final x = u * n;
    final i = x.floor() % n;
    final f = x - x.floor();
    final p0 = _path[(i - 1 + n) % n];
    final p1 = _path[i];
    final p2 = _path[(i + 1) % n];
    final p3 = _path[(i + 2) % n];
    final f2 = f * f;
    final f3 = f2 * f;
    return (p1 * 2 +
            (p2 - p0) * f +
            (p0 * 2 - p1 * 5 + p2 * 4 - p3) * f2 +
            (p1 * 3 - p0 - p2 * 3 + p3) * f3) *
        0.5;
  }

  @override
  bool shouldRepaint(HeatmapRoomPainter old) => old.gridMask != gridMask;
}
