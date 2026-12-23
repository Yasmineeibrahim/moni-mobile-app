import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class RefreshButton extends StatelessWidget {
  final Animation<double> spin;
  final VoidCallback onTap;

  const RefreshButton({super.key, required this.spin, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 126,
        height: 46,
        decoration: BoxDecoration(
          color: const Color(0xF2EDEDEC),
          borderRadius: BorderRadius.circular(23),
          boxShadow: const [
            BoxShadow(
                color: Color(0x26000000), blurRadius: 12, offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RotationTransition(
              turns: CurvedAnimation(parent: spin, curve: Curves.easeInOut),
              child: const Icon(Icons.refresh, size: 22, color: AppColors.ink),
            ),
            const SizedBox(width: 8),
            Text('Refresh',
                style:
                    interStyle(16, FontWeight.w600, AppColors.ink, ls: -0.01)),
          ],
        ),
      ),
    );
  }
}
