import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/utils/figma_gradient.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/onboarding_slide.dart';
import 'package:moni_app/custom widgets/onboarding_title.dart';

class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingSlide(
      gradient: figmaGradient(
        123.38303477184292,
        const [Color(0xFFFFFFFF), Color(0xFFF5F5F6), Color(0xFFECECEE)],
        const [0.061765, 0.54382, 0.93824],
      ),
      art: const Rect.fromLTWH(0, 330, 393, 370),
      layers: [
        FigmaImage('Onboarding 2/001_L_BG_Red_mist.png', 0, 0, 393, 852),
        const Positioned.fill(
          child: RippleRings(
            center: Offset(191.7, 520.7),
            minRadius: 84,
            maxRadius: 344,
            color: AppColors.redBright,
          ),
        ),
        FigmaImage('Onboarding 2/002_L_OB_Illustration.png', 0, 317, 384, 411),
        FigmaImage('Onboarding 2/003_L_OB_Illustration.png', 0, 317, 384, 209),
      ],
      heading: [
        OnboardingTitle(
          '02',
          const [
            [TitlePart('Find')],
            [TitlePart('Deviations', red: true), TitlePart(' Early')],
          ],
          'Automatically compare\non-site results with your\nBIM/CAD model.',
        ),
      ],
    );
  }
}
