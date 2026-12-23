import 'package:flutter/material.dart';

class GridReveal extends StatelessWidget {
  const GridReveal({super.key, required this.progress, required this.child});

  final double progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (progress >= 1) return child;
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) {
        const edge = 0.18;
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
