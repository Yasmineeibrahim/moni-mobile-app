import 'package:flutter/material.dart';

import 'package:moni_app/painters/dot_wave_painter.dart';

/// Animated dot wave: two wings of red dots that ripple outward from the
/// robot in a seamless 5-second loop. Fills its parent (393 x 852 design).
class DotWave extends StatefulWidget {
  const DotWave({
    super.key,
    this.centerX,
    this.turns = 1,
    this.intensity = 1,
    this.rows = 22,
    this.cols = 26,
  });

  final double? centerX;
  final double turns;
  final double intensity;
  final int rows;
  final int cols;

  @override
  State<DotWave> createState() => _DotWaveState();
}

class _DotWaveState extends State<DotWave> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: DotWavePainter(
          _c,
          centerX: widget.centerX,
          turns: widget.turns,
          intensity: widget.intensity,
          rows: widget.rows,
          cols: widget.cols,
        ),
      ),
    );
  }
}
