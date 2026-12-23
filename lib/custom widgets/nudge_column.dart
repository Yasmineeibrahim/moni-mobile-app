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
  final VoidCallback? onEdit;

  const NudgeColumn({
    super.key,
    required this.left,
    required this.label,
    required this.value,
    required this.fraction,
    required this.onChanged,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: left,
            top: 546,
            width: 104,
            height: 58,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onEdit,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 0,
                    top: 5,
                    child: Row(
                      children: [
                        Text(label,
                            style: interStyle(
                                13, FontWeight.w500, AppColors.step)),
                        if (onEdit != null) ...[
                          const SizedBox(width: 4),
                          const Icon(Icons.edit_outlined,
                              size: 13, color: AppColors.redBright),
                        ],
                      ],
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 24,
                    child: Text(value,
                        style: interStyle(22, FontWeight.w700, AppColors.ink,
                            ls: -0.02)),
                  ),
                ],
              ),
            ),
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
