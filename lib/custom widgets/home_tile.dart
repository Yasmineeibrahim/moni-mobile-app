import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/white_card.dart';

class HomeTile extends StatelessWidget {
  final double left;
  final String title;
  final String subtitle;
  final String iconFile;
  final int tab;

  const HomeTile({
    super.key,
    required this.left,
    required this.title,
    required this.subtitle,
    required this.iconFile,
    required this.tab,
  });

  @override
  Widget build(BuildContext context) {
    return WhiteCard(
      left: left,
      top: 450,
      width: 162,
      height: 166,
      onTap: () => goTab(context, tab),
      child: Stack(
        children: [
          Positioned(
            left: 17,
            top: 17,
            child: Text(title,
                style:
                    interStyle(26, FontWeight.w700, AppColors.ink, ls: -0.025)),
          ),
          Positioned(
            left: 17,
            top: 53,
            child: Text(subtitle,
                style: interStyle(15, FontWeight.w400, AppColors.muted,
                    ls: -0.005)),
          ),
          FigmaImage(iconFile, 84, 89, 58, 58),
        ],
      ),
    );
  }
}
