import 'package:flutter/material.dart';

import 'package:moni_app/core/animation/survey_wireframe.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/circle_button.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/scanning/screens/capture_screen.dart';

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
            child: const CircleButton(
                icon: Icons.arrow_forward_rounded, size: 52, iconSize: 26),
          ),
          Positioned(
            left: 29,
            top: 218,
            width: 338,
            height: 216,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () =>
                  Navigator.of(context).push(fadeRoute(const CaptureScreen())),
            ),
          ),
        ],
      ),
    );
  }
}
