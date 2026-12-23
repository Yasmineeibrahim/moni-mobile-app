import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/painters/scan_area_painter.dart';

class RadarLegend extends StatelessWidget {
  final int range;

  const RadarLegend({super.key, required this.range});

  @override
  Widget build(BuildContext context) {
    final label = interStyle(15, FontWeight.w600, AppColors.ink, ls: -0.01);
    return Positioned(
      left: 29,
      top: 641,
      width: 338,
      height: 46,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(23),
          boxShadow: const [
            BoxShadow(
                color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: AppColors.redBright,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: AppColors.redBright.withValues(alpha: 0.35),
                      spreadRadius: 2.5),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text('Obstacle', style: label),
            const SizedBox(width: 16),
            const CustomPaint(size: Size(14, 14), painter: ScanAreaPainter()),
            const SizedBox(width: 8),
            Text('Scan area', style: label),
            const SizedBox(width: 16),
            Text('Range',
                style:
                    interStyle(15, FontWeight.w500, AppColors.step, ls: -0.01)),
            const SizedBox(width: 7),
            Text('$range m', style: label),
          ],
        ),
      ),
    );
  }
}
