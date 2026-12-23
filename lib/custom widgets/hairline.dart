import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class Hairline extends StatelessWidget {
  final double left;
  final double top;
  final double width;
  final double height;

  const Hairline(
      {super.key,
      required this.left,
      required this.top,
      this.width = 1,
      this.height = 1});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: const ColoredBox(color: AppColors.divider),
    );
  }
}
