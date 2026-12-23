import 'package:flutter/material.dart';

import 'package:moni_app/painters/ripple_rings_painter.dart';

class RippleRings extends StatefulWidget {
  const RippleRings({
    super.key,
    required this.center,
    required this.minRadius,
    required this.maxRadius,
    required this.color,
    this.count = 4,
    this.maxOpacity = 0.5,
    this.duration = const Duration(seconds: 6),
    this.squash = 1.0,
    this.dashed = true,
    this.strokeWidth = 1.2,
  });

  final Offset center;
  final double minRadius;
  final double maxRadius;
  final Color color;
  final int count;

  final double maxOpacity;

  final Duration duration;

  final double squash;

  final bool dashed;

  final double strokeWidth;

  @override
  State<RippleRings> createState() => _RippleRingsState();
}

class _RippleRingsState extends State<RippleRings>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  @override
  void didUpdateWidget(RippleRings old) {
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
    return RepaintBoundary(
      child: CustomPaint(
        painter: RippleRingsPainter(
          t: _c,
          center: widget.center,
          minRadius: widget.minRadius,
          maxRadius: widget.maxRadius,
          color: widget.color,
          count: widget.count,
          maxOpacity: widget.maxOpacity,
          squash: widget.squash,
          dashed: widget.dashed,
          strokeWidth: widget.strokeWidth,
        ),
      ),
    );
  }
}
