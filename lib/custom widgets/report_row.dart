import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class ReportRow extends StatelessWidget {
  final double top;
  final String name;
  final VoidCallback onOpen;
  final VoidCallback onDownload;

  const ReportRow({
    super.key,
    required this.top,
    required this.name,
    required this.onOpen,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 30,
      top: top,
      width: 337,
      height: 42,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onOpen,
        child: Row(
          children: [
            Image.asset('lib/assets/images/Reports/013_L_OB_PDF_icon.png',
                width: 20, height: 25, filterQuality: FilterQuality.high),
            const SizedBox(width: 25),
            Expanded(
              child: Text(name,
                  style: interStyle(17, FontWeight.w600, AppColors.ink,
                      ls: -0.01)),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onDownload,
              child: const Padding(
                padding: EdgeInsets.all(6),
                child: Icon(Icons.download_outlined,
                    size: 24, color: AppColors.step),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
