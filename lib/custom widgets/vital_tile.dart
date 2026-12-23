import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/vital_entry.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/progress_bar.dart';
import 'package:moni_app/custom widgets/white_card.dart';

class VitalTile extends StatelessWidget {
  final VitalEntry entry;
  final double left;
  final double top;
  final VoidCallback? onTap;

  const VitalTile({
    super.key,
    required this.entry,
    required this.left,
    required this.top,
    this.onTap,
  });

  static const green = Color(0xFF22C55E);

  @override
  Widget build(BuildContext context) {
    final fill = entry.dark ? AppColors.ink : green;
    return WhiteCard(
      left: left,
      top: top,
      width: 162,
      height: 64,
      radius: 16,
      onTap: onTap,
      child: Stack(
        children: [
          FigmaImage('Vitals/${entry.icon}', 14, 13, 19, 19),
          Positioned(
            left: 40.5,
            top: 12,
            child: Text(entry.name,
                style: interStyle(17, FontWeight.w600, AppColors.ink,
                    line: 21, ls: -0.01)),
          ),
          Positioned(
            left: 139,
            top: 19,
            child: Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: green,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: green.withValues(alpha: 0.35), blurRadius: 6),
                ],
              ),
            ),
          ),
          Positioned(
            left: 14,
            top: 44,
            child: ProgressBar(
              value: entry.value,
              width: 134,
              thickness: 4,
              track: const Color(0xFFECECEF),
              fill: LinearGradient(colors: [fill, fill]),
              duration: const Duration(milliseconds: 900),
            ),
          ),
        ],
      ),
    );
  }
}
