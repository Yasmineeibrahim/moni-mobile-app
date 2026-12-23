import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class StatColumn extends StatelessWidget {
  final double centerX;
  final double top;
  final IconData? icon;
  final String value;
  final String label;
  final double labelSize;

  const StatColumn({
    super.key,
    required this.centerX,
    this.top = 576,
    this.icon,
    required this.value,
    required this.label,
    this.labelSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: centerX - 56,
      top: top,
      width: 112,
      child: Column(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 24, color: AppColors.redBright),
            const SizedBox(height: 2),
          ],
          Text(value,
              style: interStyle(22, FontWeight.w700, AppColors.ink,
                  line: 28, ls: -0.02)),
          Text(label,
              style: interStyle(labelSize, FontWeight.w400, AppColors.label,
                  line: 20, ls: -0.01)),
        ],
      ),
    );
  }
}
