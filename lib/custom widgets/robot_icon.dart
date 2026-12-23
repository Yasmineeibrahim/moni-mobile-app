import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class RobotIcon extends StatelessWidget {
  const RobotIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: Color(0x26000000), blurRadius: 14, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 18,
            decoration: BoxDecoration(
                color: AppColors.ink, borderRadius: BorderRadius.circular(9)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 2; i++)
                  Container(
                    width: 5,
                    height: 5,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: const BoxDecoration(
                        color: AppColors.redBright, shape: BoxShape.circle),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: AppColors.ink,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.redBright, width: 2),
            ),
          ),
        ],
      ),
    );
  }
}
