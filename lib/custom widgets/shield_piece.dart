import 'package:flutter/material.dart';

import 'package:moni_app/core/models/shield_image.dart';
import 'package:moni_app/custom widgets/anim_image.dart';

class ShieldPiece extends StatelessWidget {
  final ShieldImage layer;
  final Offset center;
  final double scale;
  final double opacity;
  final double k;
  final String dir;

  const ShieldPiece(
    this.layer,
    this.center,
    this.scale,
    this.opacity, {
    super.key,
    required this.k,
    required this.dir,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: (center.dx - layer.w / 2) * k,
      top: (center.dy - layer.h / 2) * k,
      width: layer.w * k,
      height: layer.h * k,
      child: Opacity(
        opacity: opacity.clamp(0.0, 1.0),
        child: Transform.scale(
          scale: scale,
          child: AnimImage('$dir/${layer.file}',
              width: layer.w * k, height: layer.h * k),
        ),
      ),
    );
  }
}
