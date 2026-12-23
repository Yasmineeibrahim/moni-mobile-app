import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class ScansTitle extends StatelessWidget {
  final String ghost;

  const ScansTitle({super.key, required this.ghost});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 3,
      top: 100,
      width: 220,
      height: 150,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (r) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFD2D2D6), Color(0x66D2D2D6)],
              ).createShader(r),
              child: Text(ghost,
                  textAlign: TextAlign.center,
                  softWrap: false,
                  style: interStyle(140, FontWeight.w700, AppColors.white,
                      line: 140, ls: -0.05)),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 88,
            child: Text('Scans',
                textAlign: TextAlign.center,
                softWrap: false,
                style: interStyle(58, FontWeight.w700, AppColors.ink,
                    line: 58, ls: -0.02)),
          ),
        ],
      ),
    );
  }
}
