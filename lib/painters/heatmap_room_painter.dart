import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Paints a live heatmap on the room illustration of onboarding 3
/// (`Onboarding 3/002_L_OB_Illustration.png`), plus a soft glow on its tile
/// grid.
///
/// A hot spot travels around the floor in a seamless loop. The floor and the
/// two walls each get the heat in their own perspective, so it looks painted
/// onto the room. The walls are warmer the closer the hot spot is to them.
///
/// All geometry is measured in the illustration's own pixels
/// ([imageSize]). The painter scales itself to whatever size it is given, so
/// place it over the image with exactly the image's rect.
class HeatmapRoomPainter extends CustomPainter {
  HeatmapRoomPainter({required this.t, this.gridMask}) : super(repaint: t);

  /// 0..1, repeating. One full trip of the hot spot around the room.
  final Animation<double> t;

  /// White lines with alpha: the room's tile grid (`007_L_OB_Grid_mask.png`).
  /// Null until it has loaded; the heat is drawn without the glow until then.
  final ui.Image? gridMask;

  static const Size imageSize = Size(1171, 1526);

  // ---------------------------------------------------------------------------
  // Room geometry. Positions on a surface are in floor-tile units.
  //   Floor: (a, b) = (distance from the left wall, distance from the right
  //          wall); (0, 0) is the back corner.
  //   Walls: (s, h) = (distance along the wall from the back corner, height
  //          above the floor, pointing up).
  // Each matrix maps those units to illustration pixels (column-major 4x4
  // perspective transforms, fitted to the tiles in the render).
  // ---------------------------------------------------------------------------
  static final Float64List _floorM = Float64List.fromList(const [
    123.29447, 60.769752, 0, -0.011741001, //
    -117.00435, 71.412617, 0, -0.0024879832, //
    0, 0, 1, 0, //
    541.05891, 606.96596, 0, 1,
  ]);
  static final Float64List _leftWallM = Float64List.fromList(const [
    -120.84728, 73.666675, 0, -0.0062590857, //
    0, -150.28455, 0, 0, //
    0, 0, 1, 0, //
    541, 610.7, 0, 1,
  ]);
  static final Float64List _rightWallM = Float64List.fromList(const [
    121.4072, 63.379107, 0, -0.0092705293, //
    0, -149.6748, 0, 0, //
    0, 0, 1, 0, //
    541, 609.2, 0, 1,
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

  /// Visible parts of each surface, in illustration pixels (doors cut out).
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

  /// Where the hot spot goes, on the floor, in (a, b) tile units. The loop
  /// is closed: after the last point it glides back to the first.
  static const List<Offset> _path = [
    Offset(0.9, 0.9), // back corner
    Offset(0.8, 2.9), // along the left wall
    Offset(2.4, 3.9), // front left
    Offset(3.6, 2.4), // front right
    Offset(3.0, 0.8), // along the right wall
    Offset(1.7, 0.5),
  ];

  // ---------------------------------------------------------------------------
  // Colours: hottest at 0, fading out by 1 (as a fraction of the heat radius).
  // ---------------------------------------------------------------------------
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

  /// Radius of a hot spot's heat, in tiles.
  static const double _radius = 2.8;

  /// Heat climbs the walls a bit higher than it spreads sideways.
  static const double _climb = 1.5;

  /// Extra distance (tiles) for the walls, so they stay orange-red while the
  /// floor under the spot is yellow, as in the original design.
  static const double _wallCool = 0.6;

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    final spots = [
      _Spot(_along(v), 0.95 + 0.05 * math.sin(v * 4 * math.pi), 0),
      // A second, cooler spot half a loop behind, so heat is never in only
      // one place.
      _Spot(_along((v + 0.5) % 1), 0.8, 0.45),
    ];

    canvas.save();
    canvas.scale(size.width / imageSize.width, size.height / imageSize.height);
    final bounds = Offset.zero & imageSize;

    // 1. The heatmap itself.
    _drawHeat(canvas, spots, _heat);

    // 2. The tile grid glowing softly: white everywhere, warm where it's hot.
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

      // Soft halo...
      canvas.saveLayer(
        bounds,
        Paint()
          ..color = const Color(0x99000000)
          ..imageFilter = ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      );
      canvas.drawPicture(lines);
      canvas.restore();
      // ...and the crisp lines on top.
      canvas.saveLayer(bounds, Paint()..color = const Color(0x8C000000));
      canvas.drawPicture(lines);
      canvas.restore();
      lines.dispose();
    }

    canvas.restore();
  }

  /// Each hot spot is a ball of heat sitting on the floor. A surface point
  /// gets the colour for its 3D distance from the spot, so the floor and the
  /// walls meet without a seam.
  void _drawHeat(Canvas canvas, List<_Spot> spots, List<Color> ramp) {
    final paint = Paint();

    // Floor
    canvas.save();
    canvas.clipPath(_floorClip);
    canvas.transform(_floorM);
    for (final s in spots) {
      _disc(canvas, paint, s.pos, 1, s.cool * _radius, s.strength, ramp);
    }
    canvas.restore();

    // Walls: the left wall runs along b, the right wall along a.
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

  /// The slice of a heat ball (radius [_radius]) through a plane that is
  /// [gap] away from its centre: a disc centred at [c], stretched
  /// [stretchY] times vertically.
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

  /// Point on the closed Catmull-Rom loop through [_path], for u in 0..1.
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

class _Spot {
  const _Spot(this.pos, this.strength, this.cool);

  /// Position on the floor, (a, b) in tiles.
  final Offset pos;

  /// 0..1, scales how opaque the heat is.
  final double strength;

  /// 0 = full heat (yellow centre); higher values make the spot cooler and
  /// smaller, as if seen from further away.
  final double cool;
}
