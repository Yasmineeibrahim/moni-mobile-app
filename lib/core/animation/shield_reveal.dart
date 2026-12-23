import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Onboarding 4 hologram: the four scan brackets open outward, then the
/// shield (with its glow) appears, then the safety helmet drops in. It holds
/// for a while, folds away and plays again, in a loop.
///
/// Place it exactly over `Onboarding 4/002_L_OB_Illustration.png` and draw
/// that image (the robot) on top, so the robot stays in front of the
/// hologram.
class ShieldReveal extends StatefulWidget {
  const ShieldReveal({
    super.key,
    this.duration = const Duration(milliseconds: 7000),
  });

  /// One full cycle: open, hold, close.
  final Duration duration;

  @override
  State<ShieldReveal> createState() => _ShieldRevealState();
}

/// A cut-out layer of the illustration, in the illustration's pixels.
class _Layer {
  const _Layer(this.file, this.x, this.y, this.w, this.h);

  final String file;
  final double x, y, w, h;

  Offset get center => Offset(x + w / 2, y + h / 2);
}

class _ShieldRevealState extends State<ShieldReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  static const double _imageWidth = 1083; // illustration pixels
  static const String _dir = 'lib/assets/images/Onboarding 4';

  static const _glow = _Layer('007_L_OB_Shield_glow.png', 0, 0, 1083, 1000);
  static const _helmet = _Layer('008_L_OB_Helmet.png', 507, 306, 364, 253);
  static const _brackets = [
    _Layer('009_L_OB_Bracket_TL.png', 369, 170, 185, 190),
    _Layer('010_L_OB_Bracket_TR.png', 831, 170, 189, 190),
    _Layer('011_L_OB_Bracket_BR.png', 840, 562, 180, 182),
    // Hidden behind the robot's lidar when open; seen while it moves.
    _Layer('012_L_OB_Bracket_BL.png', 369, 562, 180, 182),
  ];

  /// Middle of the four brackets, where they start from.
  static const Offset _frameCenter = Offset(694.5, 459);

  /// Middle of the shield, where it grows from.
  static const Offset _shieldCenter = Offset(695, 465);

  // Timeline, as fractions of one cycle: [start, end] of each move in, then
  // of each move out.
  static const _bracketsIn = Interval(0.00, 0.12, curve: Curves.easeOutBack);
  static const _shieldIn = Interval(0.08, 0.20, curve: Curves.easeOutCubic);
  static const _helmetIn = Interval(0.16, 0.28, curve: Curves.easeOutBack);
  static const _helmetOut = Interval(0.80, 0.86, curve: Curves.easeInCubic);
  static const _shieldOut = Interval(0.83, 0.89, curve: Curves.easeInCubic);
  static const _bracketsOut = Interval(0.86, 0.94, curve: Curves.easeInCubic);

  @override
  void didUpdateWidget(ShieldReveal old) {
    super.didUpdateWidget(old);
    if (old.duration != widget.duration) {
      _c
        ..duration = widget.duration
        ..repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  /// 0 = hidden, 1 = fully shown (can overshoot a little with easeOutBack).
  static double _shown(double t, Curve inC, Curve outC) =>
      inC.transform(t) - outC.transform(t);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final k = box.maxWidth / _imageWidth; // illustration px -> logical px

        Widget image(_Layer l) => Image.asset(
              '$_dir/${l.file}',
              width: l.w * k,
              height: l.h * k,
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            );

        // Places a layer with its centre moved to [center] and scaled.
        Widget place(_Layer l, Offset center, double scale, double opacity) {
          return Positioned(
            left: (center.dx - l.w / 2) * k,
            top: (center.dy - l.h / 2) * k,
            width: l.w * k,
            height: l.h * k,
            child: Opacity(
              opacity: opacity.clamp(0.0, 1.0),
              child: Transform.scale(scale: scale, child: image(l)),
            ),
          );
        }

        return RepaintBoundary(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              final t = _c.value;
              final b = _shown(t, _bracketsIn, _bracketsOut);
              final s = _shown(t, _shieldIn, _shieldOut);
              final h = _shown(t, _helmetIn, _helmetOut);
              // Brackets breathe very slightly while open.
              final breathe = 0.012 * math.sin(t * 6 * math.pi) * b.clamp(0, 1);

              // Shield + glow grow from the shield's middle.
              final shieldScale = 0.85 + 0.15 * s;
              final glowShift = (_glow.center - _shieldCenter) * shieldScale;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  if (s > 0.001)
                    place(_glow, _shieldCenter + glowShift, shieldScale, s),
                  if (h > 0.001)
                    place(
                      _helmet,
                      _helmet.center + Offset(0, -40 * (1 - h)),
                      0.7 + 0.3 * h,
                      h * 1.5,
                    ),
                  if (b > 0.001)
                    for (final l in _brackets)
                      place(
                        l,
                        _frameCenter +
                            (l.center - _frameCenter) *
                                (0.25 + 0.75 * b + breathe),
                        0.8 + 0.2 * b,
                        b * 2,
                      ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
