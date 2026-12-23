import 'package:flutter/material.dart';

import 'package:moni_app/painters/radar_sweep_painter.dart';

/// The Connecting radar: the still disc, rings and blips, with the sweep
/// turning around it once every 2.4 seconds. Fills its square parent.
class RadarSweep extends StatefulWidget {
  const RadarSweep({super.key});

  @override
  State<RadarSweep> createState() => _RadarSweepState();
}

class _RadarSweepState extends State<RadarSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'lib/assets/images/Connecting/024_p_Radar_base.png',
            fit: BoxFit.fill,
            filterQuality: FilterQuality.high,
          ),
          CustomPaint(painter: RadarSweepPainter(_c)),
        ],
      ),
    );
  }
}
