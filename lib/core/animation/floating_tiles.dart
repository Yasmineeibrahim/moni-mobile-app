import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/core/models/tile_image.dart';
import 'package:moni_app/custom widgets/floating_tile.dart';
import 'package:moni_app/custom widgets/anim_image.dart';

class FloatingTiles extends StatefulWidget {
  const FloatingTiles({
    super.key,
    this.duration = const Duration(seconds: 6),
  });

  final Duration duration;

  @override
  State<FloatingTiles> createState() => _FloatingTilesState();
}

class _FloatingTilesState extends State<FloatingTiles>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  static const double _imageWidth = 739;
  static const String _dir = 'lib/assets/images/Onboarding 6';

  static const _base = TileImage(
    '003_I_Glass_base.png',
    8,
    806,
    729.8,
    446.7,
    lift: 4,
    phase: 0.1,
  );
  static const _glow = TileImage('004_p_Base_glow.png', 92, 768, 564.1, 564.1);

  static const _tiles = [
    TileImage('005_I_Tile_3D_model.png', 71.3, 820.7, 319.1, 191.5,
        lift: 14, drift: 3, tilt: 0.8, phase: 0.0),
    TileImage('006_I_Tile_Heatmap.png', 342.1, 785, 314.9, 211.8,
        lift: 16, drift: 3, tilt: -0.8, phase: 0.27),
    TileImage('007_I_Tile_Safety.png', 32.1, 997.4, 292.3, 178.0,
        lift: 13, drift: 3, tilt: -0.7, phase: 0.55),
    TileImage('008_I_Tile_Reports.png', 297.6, 983.6, 311.1, 192.3,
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
        final k = box.maxWidth / _imageWidth;

        return RepaintBoundary(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              final t = _c.value;
              final glow = 0.8 + 0.2 * math.sin(2 * math.pi * t * 2);
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  FloatingTile(layer: _base, t: t, k: k, dir: _dir),
                  Positioned(
                    left: _glow.x * k,
                    top: _glow.y * k,
                    width: _glow.w * k,
                    height: _glow.h * k,
                    child: Opacity(
                        opacity: glow, child: AnimImage('$_dir/${_glow.file}')),
                  ),
                  for (final tile in _tiles)
                    FloatingTile(layer: tile, t: t, k: k, dir: _dir),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
