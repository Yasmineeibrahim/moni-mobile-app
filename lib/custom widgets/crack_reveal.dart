import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class CrackReveal extends StatelessWidget {
  const CrackReveal({
    super.key,
    required this.from,
    required this.progress,
    required this.child,
  });

  final Alignment from;
  final double progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (progress >= 1) return child;
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) {
        final c = from.withinRect(bounds);
        final reach = [
          bounds.topLeft,
          bounds.topRight,
          bounds.bottomLeft,
          bounds.bottomRight,
        ].map((p) => (p - c).distance).reduce(math.max);
        return ui.Gradient.radial(
          c,
          math.max(reach * progress, 0.01),
          const [Colors.white, Colors.white, Colors.transparent],
          const [0, 0.85, 1],
        );
      },
      child: child,
    );
  }
}
