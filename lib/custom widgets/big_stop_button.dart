import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class BigStopButton extends StatelessWidget {
  const BigStopButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 255,
      top: 65,
      child: GestureDetector(
        onTap: () => openOnHold(context),
        child: Container(
          width: 112,
          height: 42,
          decoration: BoxDecoration(
            gradient: AppColors.stopGradient,
            borderRadius: BorderRadius.circular(21),
            boxShadow: const [
              BoxShadow(
                  color: AppColors.redShadow,
                  blurRadius: 16,
                  offset: Offset(0, 6)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shield_outlined,
                  size: 22, color: AppColors.white),
              const SizedBox(width: 8),
              Text('STOP',
                  style: interStyle(17, FontWeight.w700, AppColors.white,
                      ls: 0.02)),
            ],
          ),
        ),
      ),
    );
  }
}
