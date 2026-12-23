import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class WifiRow extends StatelessWidget {
  final String name;
  final bool selected;
  final VoidCallback onTap;

  const WifiRow(
      {super.key,
      required this.name,
      required this.selected,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        height: 66,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 18),
          child: Row(
            children: [
              Icon(Icons.wifi,
                  size: 24,
                  color: selected ? AppColors.redBright : AppColors.ink),
              const SizedBox(width: 14),
              Expanded(
                child: Text(name,
                    style: interStyle(20, FontWeight.w700, AppColors.ink,
                        ls: -0.01)),
              ),
              const SizedBox(width: 14),
              const Icon(Icons.lock_outline, size: 20, color: AppColors.step),
              const SizedBox(width: 14),
              selected
                  ? const Icon(Icons.check,
                      size: 22, color: AppColors.redBright)
                  : const Icon(Icons.chevron_right,
                      size: 22, color: AppColors.step),
            ],
          ),
        ),
      ),
    );
  }
}
