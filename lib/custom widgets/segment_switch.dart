import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/white_card.dart';

class SegmentSwitch extends StatelessWidget {
  final double left;
  final double top;
  final double width;
  final double height;
  final List<String> labels;
  final List<IconData?> icons;
  final int index;
  final double fontSize;
  final ValueChanged<int> onChanged;

  const SegmentSwitch({
    super.key,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    required this.labels,
    this.icons = const [],
    required this.index,
    this.fontSize = 16,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final n = labels.length;
    return WhiteCard(
      left: left,
      top: top,
      width: width,
      height: height,
      radius: height / 2,
      border: AppColors.line,
      shadow: const BoxShadow(
          color: AppColors.softShadow, blurRadius: 12, offset: Offset(0, 4)),
      padding: const EdgeInsets.all(4),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            alignment: Alignment(n == 1 ? 0 : -1 + 2 * index / (n - 1), 0),
            child: FractionallySizedBox(
              widthFactor: 1 / n,
              heightFactor: 1,
              child: Container(
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(height / 2 - 4),
                  boxShadow: const [
                    BoxShadow(
                        color: AppColors.buttonShadow,
                        blurRadius: 8,
                        offset: Offset(0, 3)),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Row(children: [
              for (var i = 0; i < n; i++)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onChanged(i),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (i < icons.length && icons[i] != null) ...[
                          Icon(icons[i],
                              size: fontSize + 1,
                              color:
                                  i == index ? AppColors.white : AppColors.ink),
                          const SizedBox(width: 5),
                        ],
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: interStyle(fontSize, FontWeight.w600,
                              i == index ? AppColors.white : AppColors.ink,
                              ls: -0.01),
                          child: Text(labels[i]),
                        ),
                      ],
                    ),
                  ),
                ),
            ]),
          ),
        ],
      ),
    );
  }
}
