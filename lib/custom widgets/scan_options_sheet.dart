import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/circle_button.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/white_card.dart';

class ScanOptionsSheet extends StatelessWidget {
  final VoidCallback onClose;
  final ValueChanged<String> onOption;

  const ScanOptionsSheet(
      {super.key, required this.onClose, required this.onOption});

  @override
  Widget build(BuildContext context) {
    return WhiteCard(
      left: 15,
      top: 528,
      width: 368,
      height: 208,
      radius: 28,
      border: null,
      shadow: const BoxShadow(
          color: Color(0x1F000000), blurRadius: 30, offset: Offset(0, 6)),
      child: Stack(
        children: [
          Positioned(
            left: 162,
            top: 11,
            child: Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                  color: const Color(0xFFD6D6DC),
                  borderRadius: BorderRadius.circular(2)),
            ),
          ),
          Positioned(
            left: 15,
            top: 30,
            child: Text('Scan options',
                style: interStyle(22, FontWeight.w700, AppColors.ink,
                    line: 28, ls: -0.02)),
          ),
          Positioned(
            left: 316,
            top: 27,
            child: CircleButton(icon: Icons.close, onTap: onClose),
          ),
          Positioned(
            left: 15,
            top: 75,
            child: PillButton(
              label: 'Dimensions',
              icon: Icons.straighten,
              width: 162,
              height: 46,
              onTap: () => onOption('Dimensions'),
            ),
          ),
          Positioned(
            left: 190,
            top: 75,
            child: PillButton(
              label: 'Full Report',
              icon: Icons.description_outlined,
              width: 162,
              height: 46,
              onTap: () => onOption('Full Report'),
            ),
          ),
          Positioned(
            left: 15,
            top: 135,
            child: PillButton(
              label: 'Export',
              icon: Icons.file_upload_outlined,
              style: PillStyle.red,
              width: 162,
              height: 54,
              onTap: () => onOption('Export'),
            ),
          ),
          Positioned(
            left: 190,
            top: 135,
            child: PillButton(
              label: 'Display Deviations',
              style: PillStyle.tint,
              width: 162,
              height: 54,
              fontSize: 16,
              onTap: () => onOption('Display Deviations'),
            ),
          ),
        ],
      ),
    );
  }
}
