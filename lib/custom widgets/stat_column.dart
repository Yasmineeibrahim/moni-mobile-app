import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class StatColumn extends StatelessWidget {
  final double centerX;
  final IconData icon;
  final String value;
  final String label;

  const StatColumn({
    super.key,
    required this.centerX,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: centerX - 56,
      top: 576,
      width: 112,
      child: Column(
        children: [
          Icon(icon, size: 24, color: AppColors.redBright),
          const SizedBox(height: 2),
          Text(value,
              style: interStyle(22, FontWeight.w700, AppColors.ink,
                  line: 28, ls: -0.02)),
          Text(label,
              style: interStyle(16, FontWeight.w400, AppColors.label,
                  line: 20, ls: -0.01)),
        ],
      ),
    );
  }
}
