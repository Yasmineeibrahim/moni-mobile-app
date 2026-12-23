import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Onboarding 6 illustration, built from its Figma layers: a glass base with
/// four tiles (3D model, heatmap, safety, reports) that float gently above
/// their slots, each on its own rhythm, while the base glow breathes.
///
/// Place it where `Onboarding 6/002_L_OB_Illustration.png` was
/// (0, 0, 393 x 852): positions below are in that image's pixels (739 wide).
class FloatingTiles extends StatefulWidget {
  const FloatingTiles({
    super.key,
    this.duration = const Duration(seconds: 6),
  });

  /// One full cycle of the motion (it repeats seamlessly).
  final Duration duration;

  @override
  State<FloatingTiles> createState() => _FloatingTilesState();
}

/// A Figma layer in the 739-wide illustration's pixels, plus how it floats.
class _Layer {
  const _Layer(
    this.file,
    this.x,
    this.y,
    this.w,
    this.h, {
    this.lift = 0,
    this.drift = 0,
    this.tilt = 0,
    this.phase = 0,
  });

  final String file;
  final double x, y, w, h;

  /// How far it rises at the top of its float (illustration px).
  final double lift;

  /// How far it sways sideways (illustration px).
  final double drift;

  /// How much it rocks (degrees).
  final double tilt;

  /// Where in the cycle it starts (0..1), so the tiles don't move in step.
  final double phase;
}

class _FloatingTilesState extends State<FloatingTiles>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  static const double _imageWidth = 739;
  static const String _dir = 'lib/assets/images/Onboarding 6';

  static const _base = _Layer(
    '003_I_Glass_base.png',
    8,
    806,
    729.8,
    446.7,
    lift: 4,
    phase: 0.1,
  );
  static const _glow = _Layer('004_p_Base_glow.png', 92, 768, 564.1, 564.1);

  // Back row first, so the front row overlaps it as in the design.
  static const _tiles = [
    _Layer('005_I_Tile_3D_model.png', 71.3, 820.7, 319.1, 191.5,
        lift: 14, drift: 3, tilt: 0.8, phase: 0.0),
    _Layer('006_I_Tile_Heatmap.png', 342.1, 785, 314.9, 211.8,
        lift: 16, drift: 3, tilt: -0.8, phase: 0.27),
    _Layer('007_I_Tile_Safety.png', 32.1, 997.4, 292.3, 178.0,
        lift: 13, drift: 3, tilt: -0.7, phase: 0.55),
    _Layer('008_I_Tile_Reports.png', 297.6, 983.6, 311.1, 192.3,
        lift: 15, drift: 3, tilt: 0.7, phase: 0.78),
  ];

  @override
  void didUpdateWidget(FloatingTiles old) {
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

        Widget image(_Layer l) => Image.asset(
              '$_dir/${l.file}',
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            );

        // Every term uses whole turns of t, so the loop has no seam.
        Widget floating(_Layer l, double t) {
          final a = 2 * math.pi * (t + l.phase);
          final up = l.lift * (0.5 - 0.5 * math.cos(a)); // 0 at rest
          final side = l.drift * math.sin(a * 2 + 1);
          final rock = l.tilt * math.sin(a) * math.pi / 180;
          return Positioned(
            left: (l.x + side) * k,
            top: (l.y - up) * k,
            width: l.w * k,
            height: l.h * k,
            child: Transform.rotate(angle: rock, child: image(l)),
          );
        }

        return RepaintBoundary(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              final t = _c.value;
              final glow = 0.8 + 0.2 * math.sin(2 * math.pi * t * 2);
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  floating(_base, t),
                  Positioned(
                    left: _glow.x * k,
                    top: _glow.y * k,
                    width: _glow.w * k,
                    height: _glow.h * k,
                    child: Opacity(opacity: glow, child: image(_glow)),
                  ),
                  for (final tile in _tiles) floating(tile, t),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
