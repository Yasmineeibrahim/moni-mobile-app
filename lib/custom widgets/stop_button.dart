import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class StopButton extends StatelessWidget {
  final double top;
  final VoidCallback? onTap;

  const StopButton({super.key, this.top = 61, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 271,
      top: top,
      child: GestureDetector(
        onTap: onTap ?? () => debugPrint('STOP pressed'),
        child: Container(
          width: 96,
          height: 36,
          decoration: BoxDecoration(
            gradient: AppColors.stopGradient,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                  color: AppColors.redShadow,
                  blurRadius: 14,
                  offset: Offset(0, 6)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(2)),
              ),
              const SizedBox(width: 8),
              Text('STOP',
                  style: interStyle(14, FontWeight.w700, AppColors.white,
                      ls: 0.06)),
            ],
          ),
        ),
      ),
    );
  }
}
