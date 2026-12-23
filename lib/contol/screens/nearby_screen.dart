import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

// ---------------------------------------------------------------------------
// Screen 19: Nearby   (Figma: "Nearby" - what's around MONI)
// ---------------------------------------------------------------------------

/// Distances to the nearest thing on each side, in metres.
// TODO: fill these from the robot's LiDAR instead of the Figma values.
const _front = 1.4;
const _left = 2.2;
const _right = 1.6;
const _back = 2.8;
const _range = 3;

class NearbyScreen extends StatefulWidget {
  const NearbyScreen({super.key});

  @override
  State<NearbyScreen> createState() => _NearbyScreenState();
}

class _NearbyScreenState extends State<NearbyScreen>
    with SingleTickerProviderStateMixin {
  // One full turn of the radar sweep.
  late final AnimationController _sweep = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 4000))
    ..repeat();

  // Radar: Figma x 18, y 272, 356 x 356; its centre is at (196, 440).
  static const _radarLeft = 18.0;
  static const _radarTop = 272.0;
  static const _radarSize = 356.0;

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  // -------------------------------------------------------------------------
  // Distance chip (Figma: 66 x 50)
  // -------------------------------------------------------------------------
  Widget _chip(double left, double top, String side, double metres) {
    return Positioned(
      left: left,
      top: top,
      width: 66,
      height: 50,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1A000000), blurRadius: 14, offset: Offset(0, 5)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(side,
                style: inter(12, FontWeight.w500, AppColors.muted, line: 15)),
            Text('${metres.toStringAsFixed(1)} m',
                style: inter(16, FontWeight.w700, AppColors.ink,
                    line: 20, ls: -0.01)),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Legend (Figma: x 29, y 641, 338 x 46)
  // -------------------------------------------------------------------------
  Widget _legend() {
    final label = inter(15, FontWeight.w600, AppColors.ink, ls: -0.01);
    return Positioned(
      left: 29,
      top: 641,
      width: 338,
      height: 46,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(23),
          boxShadow: const [
            BoxShadow(
                color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: AppColors.redBright,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: AppColors.redBright.withValues(alpha: 0.35),
                      spreadRadius: 2.5),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text('Obstacle', style: label),
            const SizedBox(width: 16),
            const CustomPaint(size: Size(14, 14), painter: _WedgeIconPainter()),
            const SizedBox(width: 8),
            Text('Scan area', style: label),
            const SizedBox(width: 16),
            Text('Range',
                style: inter(15, FontWeight.w500, AppColors.step, ls: -0.01)),
            const SizedBox(width: 7),
            Text('$_range m', style: label),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PhoneCanvas(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFF1F1F3), Colors.white],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Soft pink glow (top left and bottom right).
          CanvasZone(
              portrait: Rect.fromLTWH(0, 250, 393, 400),
              landscape: Rect.fromLTWH(426, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Nearby/001_L_BG_Glow_clean.png', 0, 0, 393, 852),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 55, 393, 165),
              landscape: Rect.fromLTWH(16, 4, 393, 165),
              children: [
                ...screenHeader(
                    context, const [Seg('Nearby')], "What's around MONI."),
                modeSwitch(context, 3, left: 262, top: 143),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(8, 258, 377, 370),
              landscape: Rect.fromLTWH(440, 8, 400, 377),
              children: [
                // Static radar: disc, dot grid, range rings, crosshair, ticks.
                art('Nearby/016b_L_Radar_base.png', _radarLeft, _radarTop,
                    _radarSize, _radarSize),
                // Sweeping scan wedge + obstacles that flash as it passes.
                Positioned(
                  left: _radarLeft,
                  top: _radarTop,
                  width: _radarSize,
                  height: _radarSize,
                  child: AnimatedBuilder(
                    animation: _sweep,
                    builder: (context, _) => CustomPaint(
                        painter: _RadarPainter(_sweep.value)),
                  ),
                ),
                // MONI seen from above, in the middle.
                art('Nearby/038_p_Robot__top_view_.png', 167.3, 407.7, 57.7,
                    72.3),
                _chip(164, 265, 'Front', _front),
                _chip(13, 415, 'Left', _left),
                _chip(314, 415, 'Right', _right),
                _chip(164, 565, 'Back', _back),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(20, 632, 355, 64),
              landscape: Rect.fromLTWH(35, 196, 355, 64),
              children: [
                _legend(),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(35, 300, 355, 85),
              children: [
                bottomNavBar(context, 1),
              ]),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Radar overlay, drawn in the 356 x 356 radar box (centre at 178, 168),
// measured from the Figma "Radar" layer.
// ---------------------------------------------------------------------------
class _RadarPainter extends CustomPainter {
  /// 0..1, one full turn of the sweep.
  final double t;
  _RadarPainter(this.t);

  static const _centre = Offset(178, 168);
  static const _radius = 149.0; // out to the tick ring
  static const _wedge = 64 * math.pi / 180; // width of the scan area
  static const _startBearing = 72.0; // edge position in the Figma, degrees

  // Obstacles with a halo, as offsets from the centre.
  static const _obstacles = [
    Offset(-69.2, -100.7),
    Offset(40.3, -73.7),
    Offset(83.8, 14.9),
  ];

  // Small LiDAR points.
  static const _points = [
    Offset(-90.2, 26.8),
    Offset(89.8, 29.8),
    Offset(52.3, -78.1),
    Offset(61.3, -75.2),
    Offset(-97.7, 43.3),
    Offset(4.3, 109.3),
  ];

  /// How bright a thing at [o] is: 1 right as the edge passes, fading after.
  double _flash(Offset o, double edge) {
    final bearing = math.atan2(o.dx, -o.dy); // clockwise from straight up
    var since = (edge - bearing) % (2 * math.pi);
    if (since < 0) since += 2 * math.pi;
    return math.exp(-since / 1.2);
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Edge bearing (clockwise from up), turning clockwise.
    final edge = (_startBearing * math.pi / 180) + t * 2 * math.pi;
    // Canvas angles are measured from +x (east), clockwise.
    final edgeAngle = edge - math.pi / 2;
    final rect = Rect.fromCircle(center: _centre, radius: _radius);

    // Scan wedge: trails behind the edge, stronger towards the rim.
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

    // Bright edge line with a soft glow.
    final tip = _centre +
        Offset(math.cos(edgeAngle), math.sin(edgeAngle)) * (_radius - 2);
    final from = _centre +
        Offset(math.cos(edgeAngle), math.sin(edgeAngle)) * 26;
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

    // Obstacles: halo ring + solid dot; they light up as the sweep passes.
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

    // Small points: always visible, a touch brighter after the sweep.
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
  bool shouldRepaint(_RadarPainter old) => old.t != t;
}

// Small quarter-circle "scan area" icon for the legend.
class _WedgeIconPainter extends CustomPainter {
  const _WedgeIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(1, size.height - 1)
      ..lineTo(1, 1)
      ..arcToPoint(Offset(size.width - 1, size.height - 1),
          radius: Radius.circular(size.width - 2))
      ..close();
    canvas.drawPath(
        path, Paint()..color = AppColors.redBright.withValues(alpha: 0.25));
    canvas.drawPath(
        path,
        Paint()
          ..color = AppColors.redBright
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..strokeJoin = StrokeJoin.round);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
