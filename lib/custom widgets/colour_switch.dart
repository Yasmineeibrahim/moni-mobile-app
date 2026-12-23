import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/camera_mode.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class ColourSwitch extends StatelessWidget {
  final CameraMode view;
  final ValueChanged<CameraMode> onChanged;

  const ColourSwitch({super.key, required this.view, required this.onChanged});

  static const _labels = {
    CameraMode.colour: 'Colour',
    CameraMode.depth: 'Depth'
  };

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 29,
      top: 232,
      width: 338,
      height: 44,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
                color: AppColors.softShadow,
                blurRadius: 12,
                offset: Offset(0, 4)),
          ],
        ),
        child: Stack(
          children: [
            AnimatedAlign(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              alignment: view == CameraMode.colour
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(
                          color: AppColors.buttonShadow,
                          blurRadius: 8,
                          offset: Offset(0, 3)),
                    ],
                  ),
                ),
              ),
            ),
            Row(children: [
              for (final v in CameraMode.values)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onChanged(v),
                    child: Center(
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: interStyle(16, FontWeight.w600,
                            v == view ? AppColors.white : AppColors.ink,
                            ls: -0.01),
                        child: Text(_labels[v]!),
                      ),
                    ),
                  ),
                ),
            ]),
          ],
        ),
      ),
    );
  }
}
