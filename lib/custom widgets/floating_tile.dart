import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/core/models/tile_image.dart';
import 'package:moni_app/custom widgets/anim_image.dart';

class FloatingTile extends StatelessWidget {
  final TileImage layer;
  final double t;
  final double k;
  final String dir;

  const FloatingTile({
    super.key,
    required this.layer,
    required this.t,
    required this.k,
    required this.dir,
  });

  @override
  Widget build(BuildContext context) {
    final a = 2 * math.pi * (t + layer.phase);
    final up = layer.lift * (0.5 - 0.5 * math.cos(a));
    final side = layer.drift * math.sin(a * 2 + 1);
    final rock = layer.tilt * math.sin(a) * math.pi / 180;
    return Positioned(
      left: (layer.x + side) * k,
      top: (layer.y - up) * k,
      width: layer.w * k,
      height: layer.h * k,
      child:
          Transform.rotate(angle: rock, child: AnimImage('$dir/${layer.file}')),
    );
  }
}
