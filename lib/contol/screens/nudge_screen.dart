import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

// ---------------------------------------------------------------------------
// Screen 17: Nudge   (Figma: "iPhone 14 & 15 Pro - 17")
// The dial changes live with Distance, Angle and Speed.
// ---------------------------------------------------------------------------
class NudgeScreen extends StatelessWidget {
  const NudgeScreen({super.key});

  static const double _dialSize = 277;

  void _dialDrag(ControlCubit cubit, Offset p) {
    final dx = p.dx - _dialSize / 2;
    final dy = p.dy - _dialSize / 2;
    if (dx.abs() < 2 && dy.abs() < 2) return;
    final deg = math.atan2(dx, -dy) * 180 / math.pi; // 0 = up, clockwise +
    cubit.setAngle(deg);
  }

  List<Widget> _column({
    required double left,
    required String label,
    required String value,
    required double fraction,
    required ValueChanged<double> onChanged,
  }) {
    return [
      Positioned(
        left: left,
        top: 551,
        child: Text(label, style: inter(13, FontWeight.w500, AppColors.step)),
      ),
      Positioned(
        left: left,
        top: 570,
        child: Text(value,
            style: inter(22, FontWeight.w700, AppColors.ink, ls: -0.02)),
      ),
      Positioned(
        left: left,
        top: 609,
        child: _MiniSlider(fraction: fraction, onChanged: onChanged),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ControlCubit>();
    final s = context.watch<ControlCubit>().state;

    return PhoneCanvas(
      gradient: AppColors.lightScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(40, 226, 313, 300),
              landscape: Rect.fromLTWH(476, 0, 313, 300),
              clip: true,
              feather: 0.06,
              children: [
                art('Nudge/001_L_BG_Glow.png', 0, 0, 393, 852),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 55, 393, 165),
              landscape: Rect.fromLTWH(16, 4, 393, 165),
              children: [
                ...screenHeader(context, const [Seg('Nudge')],
                    'Small moves, exact distance.'),
                modeSwitch(context, 1, left: 260, top: 143),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(40, 226, 313, 300),
              landscape: Rect.fromLTWH(476, 0, 313, 300),
              children: [
                // The live dial
                Positioned(
                  left: 58,
                  top: 236,
                  width: _dialSize,
                  height: _dialSize,
                  child: GestureDetector(
                    onPanStart: (d) => _dialDrag(cubit, d.localPosition),
                    onPanUpdate: (d) => _dialDrag(cubit, d.localPosition),
                    onTapDown: (d) => _dialDrag(cubit, d.localPosition),
                    child: Stack(
                      children: [
                        CustomPaint(
                          size: const Size(_dialSize, _dialSize),
                          painter: _DialPainter(
                              s.angle, s.distanceFraction, s.speedFraction),
                        ),
                        const Center(child: _RobotBadge()),
                      ],
                    ),
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(20, 545, 355, 180),
              landscape: Rect.fromLTWH(35, 175, 355, 180),
              children: [
                ..._column(
                  left: 29,
                  label: 'Distance',
                  value: '${s.distance.toStringAsFixed(2)} m',
                  fraction: s.distanceFraction,
                  onChanged: cubit.setDistanceFraction,
                ),
                ..._column(
                  left: 146,
                  label: 'Angle',
                  value: '${s.angle.round()}°',
                  fraction: s.angleFraction,
                  onChanged: cubit.setAngleFraction,
                ),
                ..._column(
                  left: 263,
                  label: 'Speed',
                  value: '${s.speed.toStringAsFixed(1)} m/s',
                  fraction: s.speedFraction,
                  onChanged: cubit.setSpeedFraction,
                ),
                Positioned(
                  left: 29,
                  top: 661,
                  child: PrimaryButton(
                    label: 'Move',
                    arrow: false,
                    leading: Icons.arrow_upward,
                    onTap: cubit.move,
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(461, 305, 355, 85),
              children: [
                bottomNavBar(context, 1),
              ]),
        ],
      ),
    );
  }
}

/// White knob with a red ring on a thin track, 104 x 28.
class _MiniSlider extends StatelessWidget {
  final double fraction;
  final ValueChanged<double> onChanged;
  const _MiniSlider({required this.fraction, required this.onChanged});

  static const double _w = 104;
  static const double _knob = 24;

  void _set(double dx) {
    final f = ((dx - _knob / 2) / (_w - _knob)).clamp(0.0, 1.0).toDouble();
    onChanged(f);
  }

  @override
  Widget build(BuildContext context) {
    final x = fraction * (_w - _knob);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (d) => _set(d.localPosition.dx),
      onPanUpdate: (d) => _set(d.localPosition.dx),
      onTapDown: (d) => _set(d.localPosition.dx),
      child: SizedBox(
        width: _w,
        height: 28,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 12,
              height: 4,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Positioned(
              left: 0,
              top: 12,
              width: x + _knob / 2,
              height: 4,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.redBright,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Positioned(
              left: x,
              top: 2,
              child: Container(
                width: _knob,
                height: _knob,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.redBright, width: 2),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 6,
                        offset: Offset(0, 2)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The little robot seen from above, in the middle of the dial.
class _RobotBadge extends StatelessWidget {
  const _RobotBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: Color(0x26000000), blurRadius: 14, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 18,
            decoration: BoxDecoration(
                color: AppColors.ink, borderRadius: BorderRadius.circular(9)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 2; i++)
                  Container(
                    width: 5,
                    height: 5,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: const BoxDecoration(
                        color: AppColors.redBright, shape: BoxShape.circle),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: AppColors.ink,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.redBright, width: 2),
            ),
          ),
        ],
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  final double angle; // degrees, 0 = up, clockwise positive
  final double distance; // 0..1
  final double speed; // 0..1
  _DialPainter(this.angle, this.distance, this.speed);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    const discR = 112.0;

    // outer ticks
    final tick = Paint()
      ..color = const Color(0xFFD5D5DA)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 120; i++) {
      final a = i * 2 * math.pi / 120;
      final major = i % 10 == 0;
      const r1 = 138.0;
      final r2 = major ? 126.0 : 131.0;
      canvas.drawLine(c + Offset(math.sin(a), -math.cos(a)) * r1,
          c + Offset(math.sin(a), -math.cos(a)) * r2, tick);
    }

    // disc
    canvas.drawShadow(
        Path()..addOval(Rect.fromCircle(center: c, radius: discR)),
        const Color(0x33000000),
        14,
        false);
    canvas.drawCircle(c, discR, Paint()..color = AppColors.white);
    canvas.drawCircle(
        c,
        discR,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = AppColors.cardBorder
          ..strokeWidth = 1.5);

    // red rings
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0x40E3101E)
      ..strokeWidth = 1.5;
    canvas.drawCircle(c, 48, ring);
    canvas.drawCircle(c, 80, ring);

    // dotted rings
    final dot = Paint()..color = const Color(0xFFD0D0D5);
    for (final r in [64.0, 104.0]) {
      final n = (2 * math.pi * r / 8).round();
      for (var i = 0; i < n; i++) {
        final a = i * 2 * math.pi / n;
        canvas.drawCircle(c + Offset(math.sin(a), -math.cos(a)) * r, 1.1, dot);
      }
    }

    // wedge: its length follows Distance, its strength follows Speed
    final len = 40 + (discR - 48) * distance;
    const sweep = 36 * math.pi / 180;
    final centre = -math.pi / 2 + angle * math.pi / 180;
    final start = centre - sweep / 2;
    final rect = Rect.fromCircle(center: c, radius: len);
    final wedge = Path()
      ..moveTo(c.dx, c.dy)
      ..arcTo(rect, start, sweep, false)
      ..close();
    canvas.drawPath(
        wedge,
        Paint()
          ..color = AppColors.redBright.withValues(alpha: 0.16 + 0.34 * speed));
    canvas.drawPath(
        wedge,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = AppColors.redBright
          ..strokeWidth = 1.5
          ..strokeJoin = StrokeJoin.round);

    // handle dot at the tip of the wedge's start edge
    final h = c + Offset(math.cos(start), math.sin(start)) * len;
    canvas.drawCircle(h, 8, Paint()..color = AppColors.white);
    canvas.drawCircle(
        h,
        8,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = AppColors.redBright
          ..strokeWidth = 2.5);

    // double chevron at the top ("forward")
    final chev = Paint()
      ..style = PaintingStyle.stroke
      ..color = AppColors.redBright
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final y in [c.dy - 96, c.dy - 86]) {
      canvas.drawPath(
          Path()
            ..moveTo(c.dx - 7, y + 4)
            ..lineTo(c.dx, y - 3)
            ..lineTo(c.dx + 7, y + 4),
          chev);
    }
  }

  @override
  bool shouldRepaint(_DialPainter old) =>
      old.angle != angle || old.distance != distance || old.speed != speed;
}
