import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/services/navigation.dart';

class BottomNavBar extends StatelessWidget {
  final int active;

  const BottomNavBar({super.key, required this.active});

  static const _icons = [
    Icons.home_rounded,
    Icons.sports_esports_outlined,
    Icons.map_outlined,
    Icons.layers_outlined,
    Icons.settings_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 29,
      top: 744,
      width: 338,
      height: 74,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 26),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.cardBorder),
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
                color: Color(0x12000000),
                blurRadius: 30,
                offset: Offset(0, 10)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < _icons.length; i++)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  final onTabRoot = ModalRoute.of(context)?.isFirst ?? true;
                  if (i != active || !onTabRoot) goTab(context, i);
                },
                child: SizedBox(
                  width: 34,
                  height: 54,
                  child: Column(
                    children: [
                      const SizedBox(height: 13),
                      Icon(_icons[i],
                          size: 28,
                          color: i == active
                              ? AppColors.redBright
                              : AppColors.step),
                      const SizedBox(height: 9),
                      Container(
                        width: 34,
                        height: 4,
                        decoration: BoxDecoration(
                          color: i == active
                              ? AppColors.redBright
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
