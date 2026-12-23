import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class StopButton extends StatelessWidget {
  final double left;
  final double top;
  final bool big;
  final VoidCallback? onTap;

  const StopButton(
      {super.key,
      this.left = 271,
      this.top = 61,
      this.big = false,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onTap: onTap ?? () => debugPrint('STOP pressed'),
        child: Container(
          width: big ? 112 : 96,
          height: big ? 42 : 36,
          decoration: BoxDecoration(
            gradient: AppColors.stopGradient,
            borderRadius: BorderRadius.circular(big ? 21 : 18),
            boxShadow: [
              BoxShadow(
                  color: AppColors.redShadow,
                  blurRadius: big ? 16 : 14,
                  offset: const Offset(0, 6)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              big
                  ? const Icon(Icons.shield_outlined,
                      size: 22, color: AppColors.white)
                  : Container(
                      width: 11,
                      height: 11,
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(2)),
                    ),
              const SizedBox(width: 8),
              Text('STOP',
                  style: interStyle(
                      big ? 17 : 14, FontWeight.w700, AppColors.white,
                      ls: big ? 0.02 : 0.06)),
            ],
          ),
        ),
      ),
    );
  }
}
