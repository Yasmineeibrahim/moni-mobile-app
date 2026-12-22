import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Reveals [child] as a circle growing from [from]: a crack "forming".
class GrowReveal extends StatelessWidget {
  const GrowReveal({
    super.key,
    required this.from,
    required this.progress,
    required this.child,
  });

  final Alignment from;
  final double progress; // 0..1
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (progress >= 1) return child;
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) {
        final c = from.withinRect(bounds);
        // Far enough to cover the whole layer from the start point.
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

/// Reveals [child] with a soft edge sweeping from left to right.
class SweepReveal extends StatelessWidget {
  const SweepReveal({super.key, required this.progress, required this.child});

  final double progress; // 0..1
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (progress >= 1) return child;
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) {
        const edge = 0.18; // soft edge width, as a fraction of the width
        final x = -edge + (1 + edge) * progress;
        return LinearGradient(
          colors: const [Colors.white, Colors.transparent],
          stops: [x.clamp(0.0, 1.0), (x + edge).clamp(0.0, 1.0)],
        ).createShader(bounds);
      },
      child: child,
    );
  }
}
