import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/core/models/shield_image.dart';
import 'package:moni_app/custom widgets/shield_piece.dart';

class ShieldReveal extends StatefulWidget {
  const ShieldReveal({
    super.key,
    this.duration = const Duration(milliseconds: 7000),
  });

  final Duration duration;

  @override
  State<ShieldReveal> createState() => _ShieldRevealState();
}

class _ShieldRevealState extends State<ShieldReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  static const double _imageWidth = 1083;
  static const String _dir = 'lib/assets/images/Onboarding 4';

  static const _glow =
      ShieldImage('007_L_OB_Shield_glow.png', 0, 0, 1083, 1000);
  static const _helmet = ShieldImage('008_L_OB_Helmet.png', 507, 306, 364, 253);
  static const _brackets = [
    ShieldImage('009_L_OB_Bracket_TL.png', 369, 170, 185, 190),
    ShieldImage('010_L_OB_Bracket_TR.png', 831, 170, 189, 190),
    ShieldImage('011_L_OB_Bracket_BR.png', 840, 562, 180, 182),
    ShieldImage('012_L_OB_Bracket_BL.png', 369, 562, 180, 182),
  ];

  static const Offset _frameCenter = Offset(694.5, 459);

  static const Offset _shieldCenter = Offset(695, 465);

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

  static double _shown(double t, Curve inC, Curve outC) =>
      inC.transform(t) - outC.transform(t);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final k = box.maxWidth / _imageWidth;

        return RepaintBoundary(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              final t = _c.value;
              final b = _shown(t, _bracketsIn, _bracketsOut);
              final s = _shown(t, _shieldIn, _shieldOut);
              final h = _shown(t, _helmetIn, _helmetOut);
              final breathe = 0.012 * math.sin(t * 6 * math.pi) * b.clamp(0, 1);

              final shieldScale = 0.85 + 0.15 * s;
              final glowShift = (_glow.center - _shieldCenter) * shieldScale;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  if (s > 0.001)
                    ShieldPiece(
                        k: k,
                        dir: _dir,
                        _glow,
                        _shieldCenter + glowShift,
                        shieldScale,
                        s),
                  if (h > 0.001)
                    ShieldPiece(
                      k: k,
                      dir: _dir,
                      _helmet,
                      _helmet.center + Offset(0, -40 * (1 - h)),
                      0.7 + 0.3 * h,
                      h * 1.5,
                    ),
                  if (b > 0.001)
                    for (final l in _brackets)
                      ShieldPiece(
                        k: k,
                        dir: _dir,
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
