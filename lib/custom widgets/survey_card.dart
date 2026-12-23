import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/survey_wireframe.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/figma_image.dart';

class SurveyCard extends StatelessWidget {
  const SurveyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const FigmaImage('Home/008_L_OB_New_Survey.png', 0, 199.7, 393, 280),
          const Positioned(
            left: 29,
            top: 218,
            width: 338,
            height: 216,
            child: SurveyWireframe(),
          ),
          Positioned(
            left: 296.7,
            top: 364,
            width: 52,
            height: 52,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: Color(0x33000000),
                      blurRadius: 12,
                      offset: Offset(0, 4)),
                ],
              ),
              child: const Icon(Icons.arrow_forward_rounded,
                  size: 26, color: Color(0xFF111111)),
            ),
          ),
          Positioned(
            left: 29,
            top: 218,
            width: 338,
            height: 216,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => goTab(context, 2),
            ),
          ),
        ],
      ),
    );
  }
}
