import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/floating_tiles.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/utils/figma_gradient.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/onboarding_slide.dart';
import 'package:moni_app/custom widgets/onboarding_title.dart';

class Onboarding6Screen extends StatelessWidget {
  const Onboarding6Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingSlide(
      gradient: figmaGradient(
        119.96708288444083,
        const [Color(0xFFFFFFFF), Color(0xFFF5F5F6), Color(0xFFEEEEF0)],
        const [0.044444, 0.5, 0.95556],
      ),
      art: const Rect.fromLTWH(0, 300, 393, 420),
      layers: [
        FigmaImage('Onboarding 6/001_L_BG_Red_haze.png', 0, 0, 393, 852),
        const Positioned.fill(
          child: RippleRings(
            center: Offset(204.5, 524.9),
            minRadius: 44.4,
            maxRadius: 304.4,
            color: AppColors.redBright,
          ),
        ),
        const Positioned.fill(child: FloatingTiles()),
      ],
      heading: [
        OnboardingTitle(
          '06',
          const [
            [TitlePart('All Your Insights')],
            [TitlePart('in '), TitlePart('One Place', red: true)],
          ],
          '3D models, reports, heatmaps,\nand safety results — unified\nand accessible.',
        ),
      ],
    );
  }
}
