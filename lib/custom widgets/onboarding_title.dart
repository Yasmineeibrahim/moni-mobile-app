import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/core/utils/red_title.dart';

class OnboardingTitle extends StatelessWidget {
  final String step;
  final List<List<TitlePart>> titleLines;
  final String body;

  const OnboardingTitle(this.step, this.titleLines, this.body, {super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 28,
      top: 118,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(step,
              style: interStyle(16, FontWeight.w500, AppColors.step, ls: 0.02)),
          const SizedBox(height: 12),
          Text.rich(
            redTitle(
                titleLines,
                interStyle(38, FontWeight.w700, AppColors.ink,
                    line: 42, ls: -0.025)),
            softWrap: false,
          ),
          const SizedBox(height: 16),
          Text(body,
              softWrap: false,
              style: interStyle(20, FontWeight.w400, AppColors.body,
                  line: 26, ls: -0.01)),
        ],
      ),
    );
  }
}
