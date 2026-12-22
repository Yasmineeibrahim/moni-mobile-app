import 'package:flutter/material.dart';

import 'package:moni_app/painters/check_painter.dart';

class AnimatedCheck extends StatefulWidget {
  const AnimatedCheck({super.key, this.size = 56});

  final double size;

  @override
  State<AnimatedCheck> createState() => _AnimatedCheckState();
}

class _AnimatedCheckState extends State<AnimatedCheck>
    with SingleTickerProviderStateMixin {
  static const int _cycleMs = 3000;
  static const int _drawMs = 1600;

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: _cycleMs),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => CustomPaint(
          size: Size.square(widget.size),
          painter: CheckPainter(
            (_c.value * _cycleMs / _drawMs).clamp(0.0, 1.0),
          ),
        ),
      ),
    );
  }
}
