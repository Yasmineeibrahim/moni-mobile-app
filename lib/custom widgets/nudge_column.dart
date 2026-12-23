import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/nudge_slider.dart';

class NudgeColumn extends StatelessWidget {
  final double left;
  final String label;
  final String value;
  final double fraction;
  final ValueChanged<double> onChanged;

  const NudgeColumn({
    super.key,
    required this.left,
    required this.label,
    required this.value,
    required this.fraction,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: left,
            top: 551,
            child: Text(label,
                style: interStyle(13, FontWeight.w500, AppColors.step)),
          ),
          Positioned(
            left: left,
            top: 570,
            child: Text(value,
                style:
                    interStyle(22, FontWeight.w700, AppColors.ink, ls: -0.02)),
          ),
          Positioned(
            left: left,
            top: 609,
            child: NudgeSlider(fraction: fraction, onChanged: onChanged),
          ),
        ],
      ),
    );
  }
}
