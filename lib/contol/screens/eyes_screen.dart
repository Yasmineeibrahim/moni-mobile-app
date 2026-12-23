import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

// ---------------------------------------------------------------------------
// Screen 18: Eyes   (Figma: "Eyes" - see what MONI's camera sees)
// ---------------------------------------------------------------------------

/// Which camera picture is shown.
enum EyesView { colour, depth }

class EyesScreen extends StatefulWidget {
  const EyesScreen({super.key});

  @override
  State<EyesScreen> createState() => _EyesScreenState();
}

class _EyesScreenState extends State<EyesScreen> with TickerProviderStateMixin {
  EyesView _view = EyesView.colour;

  // Laser glow breathing + LiDAR points twinkling.
  late final AnimationController _pulse = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1800))
    ..repeat(reverse: true);

  // One turn of the refresh icon when Refresh is tapped.
  late final AnimationController _refreshSpin = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 700));

  // Camera card: Figma x 29, y 286, 338 x 438.
  static const _cardLeft = 29.0;
  static const _cardTop = 286.0;
  static const _cardW = 338.0;
  static const _cardH = 438.0;

  @override
  void dispose() {
    _pulse.dispose();
    _refreshSpin.dispose();
    super.dispose();
  }

  void _refresh() {
    // TODO: ask the robot for a fresh camera frame.
    debugPrint('Eyes: refresh ${_view.name} camera');
    _refreshSpin.forward(from: 0);
  }

  // -------------------------------------------------------------------------
  // Colour / Depth switch (Figma: x 29, y 232, 338 x 44)
  // -------------------------------------------------------------------------
  Widget _viewSwitch() {
    Widget label(EyesView v, String text) {
      final on = _view == v;
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _view = v),
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: inter(16, FontWeight.w600,
                  on ? AppColors.white : AppColors.ink, ls: -0.01),
              child: Text(text),
            ),
          ),
        ),
      );
    }

    return Positioned(
      left: 29,
      top: 232,
      width: 338,
      height: 44,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
                color: AppColors.softShadow,
                blurRadius: 12,
                offset: Offset(0, 4)),
          ],
        ),
        child: Stack(
          children: [
            // Red pill that slides under the selected word.
            AnimatedAlign(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              alignment: _view == EyesView.colour
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(
                          color: AppColors.buttonShadow,
                          blurRadius: 8,
                          offset: Offset(0, 3)),
                    ],
                  ),
                ),
              ),
            ),
            Row(children: [
              label(EyesView.colour, 'Colour'),
              label(EyesView.depth, 'Depth'),
            ]),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Camera card
  // -------------------------------------------------------------------------
  Widget _cameraFeed() {
    final feed = Image.asset(
      'lib/assets/images/Eyes/017_I_Camera_feed.png',
      width: _cardW,
      height: _cardH,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
    );
    if (_view == EyesView.colour) return feed;
    // Depth: until the robot sends a real depth image, show the same picture
    // as a red near/far shading (bright = near, dark = far).
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix([
        0.9, 0.9, 0.9, 0, -150, //
        0.1, 0.1, 0.1, 0, -20, //
        0.12, 0.12, 0.12, 0, -20, //
        0, 0, 0, 1, 0,
      ]),
      child: feed,
    );
  }

  Widget _refreshButton() {
    return GestureDetector(
      onTap: _refresh,
      child: Container(
        width: 126,
        height: 46,
        decoration: BoxDecoration(
          color: const Color(0xF2EDEDEC),
          borderRadius: BorderRadius.circular(23),
          boxShadow: const [
            BoxShadow(
                color: Color(0x26000000), blurRadius: 12, offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RotationTransition(
              turns: CurvedAnimation(
                  parent: _refreshSpin, curve: Curves.easeInOut),
              child: const Icon(Icons.refresh, size: 22, color: AppColors.ink),
            ),
            const SizedBox(width: 8),
            Text('Refresh',
                style: inter(16, FontWeight.w600, AppColors.ink, ls: -0.01)),
          ],
        ),
      ),
    );
  }

  Widget _cameraCard() {
    return Positioned(
      left: _cardLeft,
      top: _cardTop,
      width: _cardW,
      height: _cardH,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 10)),
          ],
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.white, width: 2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: KeyedSubtree(
                    key: ValueKey(_view), child: _cameraFeed()),
              ),
              // Brackets, reticle, laser line and LiDAR points.
              AnimatedBuilder(
                animation: _pulse,
                builder: (context, _) => CustomPaint(
                    painter: _CameraOverlayPainter(_pulse.value)),
              ),
              // Refresh pill: card x 106, y 372.
              Positioned(left: 106, top: 372, child: _refreshButton()),
            ],
          ),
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
          // Soft red glow behind the camera card (bottom right).
          CanvasZone(
              portrait: Rect.fromLTWH(0, 400, 393, 452),
              landscape: Rect.fromLTWH(426, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Eyes/001_L_BG_Glow_clean.png', 0, 0, 393, 852),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 55, 393, 165),
              landscape: Rect.fromLTWH(16, 4, 393, 165),
              children: [
                ...screenHeader(
                    context, const [Seg('Eyes')], 'See what MONI sees.'),
                modeSwitch(context, 2, left: 260, top: 142),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(20, 226, 355, 56),
              landscape: Rect.fromLTWH(35, 182, 355, 56),
              children: [
                _viewSwitch(),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(14, 280, 365, 462),
              landscape: Rect.fromLTWH(440, 6, 400, 381),
              children: [
                _cameraCard(),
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
// Camera overlay, drawn in card coordinates (338 x 438), measured from the
// Figma "Camera view" layer.
// ---------------------------------------------------------------------------
class _CameraOverlayPainter extends CustomPainter {
  /// 0..1, drives the laser glow and the twinkling points.
  final double t;
  _CameraOverlayPainter(this.t);

  // LiDAR points (x, y, radius).
  static const _points = [
    (109.8, 307.8, 1.6),
    (231.8, 309.8, 1.6),
    (127.8, 327.8, 1.6),
    (247.8, 335.8, 1.6),
    (45.8, 339.8, 2.2),
    (213.8, 351.8, 1.6),
    (91.8, 369.8, 1.6),
    (285.8, 373.8, 2.2),
    (65.8, 401.8, 1.6),
    (261.8, 405.8, 2.2),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final white = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.square;

    // Corner brackets: 28 x 28, 19 px in from each edge.
    void corner(double x, double y, double dx, double dy, double len) {
      canvas.drawPath(
        Path()
          ..moveTo(x + dx * len, y)
          ..lineTo(x, y)
          ..lineTo(x, y + dy * len),
        white,
      );
    }

    const inset = 20.0, arm = 27.0;
    corner(inset, inset, 1, 1, arm);
    corner(size.width - inset, inset, -1, 1, arm);
    corner(inset, size.height - inset, 1, -1, arm);
    corner(size.width - inset, size.height - inset, -1, -1, arm);

    // Reticle box: x 121-217, y 206-266, 13 px arms.
    const rl = 121.0, rt = 206.0, rr = 217.0, rb = 266.0, ra = 13.0;
    corner(rl, rt, 1, 1, ra);
    corner(rr, rt, -1, 1, ra);
    corner(rl, rb, 1, -1, ra);
    corner(rr, rb, -1, -1, ra);

    // Centre dot: red with a white ring.
    const dot = Offset(169, 236);
    canvas.drawCircle(dot, 5.2, Paint()..color = Colors.white);
    canvas.drawCircle(dot, 3.4, Paint()..color = AppColors.redBright);

    // Laser line at y 271, fading out at both ends, glow breathing.
    const laserY = 271.0;
    final glowStrength = 0.55 + 0.45 * t;
    final fade = LinearGradient(colors: [
      AppColors.alertRed.withValues(alpha: 0),
      AppColors.alertRed,
      AppColors.alertRed,
      AppColors.alertRed.withValues(alpha: 0),
    ], stops: const [0, 0.18, 0.82, 1]);
    final rect = Rect.fromLTWH(0, laserY - 10, size.width, 20);
    canvas.drawLine(
      const Offset(0, laserY),
      Offset(size.width, laserY),
      Paint()
        ..shader = fade.createShader(rect)
        ..strokeWidth = 10
        ..color = AppColors.alertRed.withValues(alpha: 0.5 * glowStrength)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6 * glowStrength),
    );
    canvas.drawLine(
      const Offset(0, laserY),
      Offset(size.width, laserY),
      Paint()
        ..shader = fade.createShader(rect)
        ..strokeWidth = 3,
    );

    // LiDAR points, each twinkling a little out of step with the others.
    for (var i = 0; i < _points.length; i++) {
      final (x, y, r) = _points[i];
      final phase = (t + i * 0.37) % 1.0;
      final a = 0.55 + 0.45 * math.sin(phase * math.pi);
      canvas.drawCircle(
        Offset(x, y),
        r * 2.4,
        Paint()
          ..color = AppColors.alertRed.withValues(alpha: 0.25 * a)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );
      canvas.drawCircle(Offset(x, y), r,
          Paint()..color = AppColors.alertRed.withValues(alpha: a));
    }
  }

  @override
  bool shouldRepaint(_CameraOverlayPainter old) => old.t != t;
}
