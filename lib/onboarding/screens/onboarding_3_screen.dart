import 'package:flutter/material.dart';

import 'package:moni_app/core/animation/moving_heatmap.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/onboarding_slide.dart';
import 'package:moni_app/custom widgets/onboarding_title.dart';

class Onboarding3Screen extends StatelessWidget {
  const Onboarding3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingSlide(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFFFFF), Color(0xFFF6F6F7), Color(0xFFEAEAEC)],
        stops: [0, 0.45, 1],
      ),
      art: const Rect.fromLTWH(0, 270, 393, 512),
      layers: [
        FigmaImage('Onboarding 3/001_L_BG_Red_glow.png', 0, 0, 393, 852),
        FigmaImage('Onboarding 3/002_L_OB_Illustration.png', 0, 270, 393, 512),
        const Positioned(
          left: 0,
          top: 270,
          width: 393,
          height: 512,
          child: MovingHeatmap(),
        ),
      ],
      heading: [
        OnboardingTitle(
          '03',
          const [
            [TitlePart('Generate')],
            [TitlePart('Clear '), TitlePart('Heatmaps', red: true)],
          ],
          'Visualize deviations, risks,\nand key areas at a glance.',
        ),
      ],
    );
  }
}
