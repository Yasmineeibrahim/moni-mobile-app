import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class WifiDivider extends StatelessWidget {
  const WifiDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 58, right: 18),
      child: Container(height: 1, color: AppColors.line),
    );
  }
}
