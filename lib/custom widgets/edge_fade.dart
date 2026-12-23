import 'package:flutter/material.dart';

class EdgeFade extends StatelessWidget {
  final Axis axis;
  final double feather;
  final Widget child;

  const EdgeFade(
      {super.key,
      required this.axis,
      required this.feather,
      required this.child});

  @override
  Widget build(BuildContext context) {
    final f = feather.clamp(0.0, 0.5);
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) => LinearGradient(
        begin: axis == Axis.horizontal
            ? Alignment.centerLeft
            : Alignment.topCenter,
        end: axis == Axis.horizontal
            ? Alignment.centerRight
            : Alignment.bottomCenter,
        colors: const [
          Colors.transparent,
          Colors.white,
          Colors.white,
          Colors.transparent,
        ],
        stops: [0, f, 1 - f, 1],
      ).createShader(bounds),
      child: child,
    );
  }
}
