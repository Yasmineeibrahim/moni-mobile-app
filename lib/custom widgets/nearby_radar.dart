import 'package:flutter/material.dart';

import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/painters/nearby_radar_painter.dart';

class NearbyRadar extends StatelessWidget {
  final Animation<double> sweep;

  const NearbyRadar({super.key, required this.sweep});

  static const _left = 18.0;
  static const _top = 272.0;
  static const _size = 356.0;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const FigmaImage(
              'Nearby/016b_L_Radar_base.png', _left, _top, _size, _size),
          Positioned(
            left: _left,
            top: _top,
            width: _size,
            height: _size,
            child: AnimatedBuilder(
              animation: sweep,
              builder: (context, _) =>
                  CustomPaint(painter: NearbyRadarPainter(sweep.value)),
            ),
          ),
          const FigmaImage(
              'Nearby/038_p_Robot__top_view_.png', 167.3, 407.7, 57.7, 72.3),
        ],
      ),
    );
  }
}
