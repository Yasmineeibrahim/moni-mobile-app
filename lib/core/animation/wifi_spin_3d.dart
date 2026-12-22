import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The Wi-Fi symbol turning around its upright axis like a solid 3D object.
///
/// The image is stacked in thin slices front to back, so when it turns the
/// slices spread apart and give it thickness instead of looking like a flat
/// card. Inner slices are darker, like the sides of the object.
class WifiSpin3D extends StatefulWidget {
  const WifiSpin3D({
    super.key,
    required this.asset,
    this.axis = 0.5,
    this.depth = 12,
    this.slices = 20,
    this.duration = const Duration(seconds: 7),
  });

  final String asset;

  /// Horizontal position of the turning axis, as a fraction of the width.
  final double axis;

  /// Thickness of the object, in logical pixels.
  final double depth;
  final int slices;
  final Duration duration;

  @override
  State<WifiSpin3D> createState() => _WifiSpin3DState();
}

class _WifiSpin3DState extends State<WifiSpin3D>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(widget.asset, fit: BoxFit.fill);
    final n = widget.slices;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value;
          final angle = 2 * math.pi * t - 0.25 * math.sin(4 * math.pi * t);
          final facing = math.cos(angle);
          final order = List.generate(n, (i) => i)
            ..sort((a, b) {
              final za = (a / (n - 1) - 0.5) * facing;
              final zb = (b / (n - 1) - 0.5) * facing;
              return zb.compareTo(za);
            });
          return Stack(
            fit: StackFit.expand,
            children: [
              for (final i in order)
                Transform(
                  alignment: FractionalOffset(widget.axis, 0.5),
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0007)
                    ..rotateY(angle)
                    ..translateByDouble(
                        0, 0, (i / (n - 1) - 0.5) * widget.depth, 1),
                  child: i == 0 || i == n - 1
                      ? image
                      : Image.asset(
                          widget.asset,
                          fit: BoxFit.fill,
                          color: Color.lerp(const Color(0xFF9A9A9E),
                              const Color(0xFF6E6E74), _edge(i, n)),
                          colorBlendMode: BlendMode.modulate,
                        ),
                ),
            ],
          );
        },
      ),
    );
  }

  static double _edge(int i, int n) => 1 - ((i / (n - 1) - 0.5).abs() * 2);
}
