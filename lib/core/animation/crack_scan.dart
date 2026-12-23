import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/core/models/crack_image.dart';
import 'package:moni_app/custom widgets/crack_reveal.dart';
import 'package:moni_app/custom widgets/anim_image.dart';
import 'package:moni_app/custom widgets/scaled_box.dart';
import 'package:moni_app/custom widgets/grid_reveal.dart';

class CrackScan extends StatefulWidget {
  const CrackScan({
    super.key,
    this.duration = const Duration(milliseconds: 7000),
  });

  final Duration duration;

  @override
  State<CrackScan> createState() => _CrackScanState();
}

class _CrackScanState extends State<CrackScan>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  static const double _imageWidth = 762;
  static const String _dir = 'lib/assets/images/Onboarding 5';

  static const _wall = CrackImage('003_I_Wall.png', 0, 612.1, 761.3, 988.1);
  static const _grid = CrackImage('004_I_Grid.png', 301, 610, 461.3, 989.7);
  static const _crackLeft =
      CrackImage('005_I_Crack_Left_face.png', 90, 919, 187.2, 448.5);
  static const _crackRight =
      CrackImage('006_I_Crack_Right_face.png', 457, 950, 134.6, 331.5);
  static const _glow =
      CrackImage('007_p_Scan_glow.png', 220, 767, 563.4, 619.6);
  static const _bracket =
      CrackImage('008_I_Scan_bracket.png', 331, 872, 385.3, 408.5);

  static const Alignment _leftStart = Alignment(0.98, -0.54);
  static const Alignment _rightStart = Alignment(0.98, -0.96);

  static const _leftForm = Interval(0.00, 0.16, curve: Curves.easeInOutCubic);
  static const _rightForm = Interval(0.06, 0.22, curve: Curves.easeInOutCubic);
  static const _gridIn = Interval(0.22, 0.36, curve: Curves.easeInOut);
  static const _glowIn = Interval(0.32, 0.44, curve: Curves.easeOut);
  static const _bracketIn = Interval(0.34, 0.46, curve: Curves.easeOutBack);
  static const _out = Interval(0.84, 0.94, curve: Curves.easeIn);

  @override
  void didUpdateWidget(CrackScan old) {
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

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final k = box.maxWidth / _imageWidth;

        final wall = ScaledBox(
            rect: _wall.rect, k: k, child: AnimImage('$_dir/${_wall.file}'));

        return RepaintBoundary(
          child: AnimatedBuilder(
            animation: _c,
            child: wall,
            builder: (context, wall) {
              final t = _c.value;
              final fade = 1 - _out.transform(t);
              final left = _leftForm.transform(t);
              final right = _rightForm.transform(t);
              final grid = _gridIn.transform(t);
              final glow = _glowIn.transform(t) * fade;
              final bracket = _bracketIn.transform(t);
              final pulse = 1 + 0.015 * math.sin(t * 8 * math.pi) * bracket;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  wall!,
                  if (grid > 0 && fade > 0)
                    ScaledBox(
                      rect: _grid.rect,
                      k: k,
                      child: Opacity(
                        opacity: fade,
                        child: GridReveal(
                            progress: grid,
                            child: AnimImage('$_dir/${_grid.file}')),
                      ),
                    ),
                  if (glow > 0.001)
                    ScaledBox(
                        rect: _glow.rect,
                        k: k,
                        child: Opacity(
                            opacity: glow,
                            child: AnimImage('$_dir/${_glow.file}'))),
                  if (left > 0 && fade > 0)
                    ScaledBox(
                      rect: _crackLeft.rect,
                      k: k,
                      child: Opacity(
                        opacity: fade,
                        child: CrackReveal(
                          from: _leftStart,
                          progress: left,
                          child: AnimImage('$_dir/${_crackLeft.file}'),
                        ),
                      ),
                    ),
                  if (right > 0 && fade > 0)
                    ScaledBox(
                      rect: _crackRight.rect,
                      k: k,
                      child: Opacity(
                        opacity: fade,
                        child: CrackReveal(
                          from: _rightStart,
                          progress: right,
                          child: AnimImage('$_dir/${_crackRight.file}'),
                        ),
                      ),
                    ),
                  if (bracket > 0.001 && fade > 0)
                    ScaledBox(
                      rect: _bracket.rect,
                      k: k,
                      child: Opacity(
                        opacity: (bracket * 1.6).clamp(0.0, 1.0) * fade,
                        child: Transform.scale(
                          scale: (1.35 - 0.35 * bracket) * pulse,
                          child: AnimImage('$_dir/${_bracket.file}'),
                        ),
                      ),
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
