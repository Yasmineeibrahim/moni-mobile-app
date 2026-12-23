import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class DistanceChip extends StatelessWidget {
  final double left;
  final double top;
  final String side;
  final double metres;

  const DistanceChip({
    super.key,
    required this.left,
    required this.top,
    required this.side,
    required this.metres,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      width: 66,
      height: 50,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1A000000), blurRadius: 14, offset: Offset(0, 5)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(side,
                style:
                    interStyle(12, FontWeight.w500, AppColors.muted, line: 15)),
            Text('${metres.toStringAsFixed(1)} m',
                style: interStyle(16, FontWeight.w700, AppColors.ink,
                    line: 20, ls: -0.01)),
          ],
        ),
      ),
    );
  }
}
