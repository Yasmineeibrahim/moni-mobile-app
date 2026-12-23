import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/custom widgets/reveal_masks.dart';

/// Onboarding 5 illustration, built from its Figma layers and animated:
/// both cracks form, then the inspection grid sweeps across the right face
/// and the scan brackets lock onto the crack there. It holds, fades out and
/// plays again, in a loop.
///
/// Place it where `Onboarding 5/002_L_OB_Illustration.png` was
/// (0, 26, 393 x 826): positions below are in that image's pixels (762 wide).
class CrackScan extends StatefulWidget {
  const CrackScan({
    super.key,
    this.duration = const Duration(milliseconds: 7000),
  });

  /// One full cycle.
  final Duration duration;

  @override
  State<CrackScan> createState() => _CrackScanState();
}

/// A Figma layer: file, where it sits and how big it is, in the 762-wide
/// illustration's pixels.
class _Layer {
  const _Layer(this.file, this.x, this.y, this.w, this.h);

  final String file;
  final double x, y, w, h;
}

class _CrackScanState extends State<CrackScan>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  static const double _imageWidth = 762;
  static const String _dir = 'lib/assets/images/Onboarding 5';

  static const _wall = _Layer('003_I_Wall.png', 0, 612.1, 761.3, 988.1);
  static const _grid = _Layer('004_I_Grid.png', 301, 610, 461.3, 989.7);
  static const _crackLeft =
      _Layer('005_I_Crack_Left_face.png', 90, 919, 187.2, 448.5);
  static const _crackRight =
      _Layer('006_I_Crack_Right_face.png', 457, 950, 134.6, 331.5);
  static const _glow = _Layer('007_p_Scan_glow.png', 220, 767, 563.4, 619.6);
  static const _bracket =
      _Layer('008_I_Scan_bracket.png', 331, 872, 385.3, 408.5);

  /// Where each crack starts, as a fraction of its layer (top-right ends).
  static const Alignment _leftStart = Alignment(0.98, -0.54);
  static const Alignment _rightStart = Alignment(0.98, -0.96);

  // Timeline, as fractions of one cycle.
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
        final k = box.maxWidth / _imageWidth; // illustration px -> logical px

        Widget place(_Layer l, Widget child) => Positioned(
              left: l.x * k,
              top: l.y * k,
              width: l.w * k,
              height: l.h * k,
              child: child,
            );

        Widget image(_Layer l) => Image.asset(
              '$_dir/${l.file}',
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            );

        final wall = place(_wall, image(_wall));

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
              // Brackets breathe a little while locked on.
              final pulse = 1 + 0.015 * math.sin(t * 8 * math.pi) * bracket;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  wall!,
                  if (grid > 0 && fade > 0)
                    place(
                      _grid,
                      Opacity(
                        opacity: fade,
                        child: SweepReveal(progress: grid, child: image(_grid)),
                      ),
                    ),
                  if (glow > 0.001)
                    place(_glow, Opacity(opacity: glow, child: image(_glow))),
                  if (left > 0 && fade > 0)
                    place(
                      _crackLeft,
                      Opacity(
                        opacity: fade,
                        child: GrowReveal(
                          from: _leftStart,
                          progress: left,
                          child: image(_crackLeft),
                        ),
                      ),
                    ),
                  if (right > 0 && fade > 0)
                    place(
                      _crackRight,
                      Opacity(
                        opacity: fade,
                        child: GrowReveal(
                          from: _rightStart,
                          progress: right,
                          child: image(_crackRight),
                        ),
                      ),
                    ),
                  if (bracket > 0.001 && fade > 0)
                    place(
                      _bracket,
                      Opacity(
                        opacity: (bracket * 1.6).clamp(0.0, 1.0) * fade,
                        child: Transform.scale(
                          // Starts wide and closes in on the crack.
                          scale: (1.35 - 0.35 * bracket) * pulse,
                          child: image(_bracket),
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
