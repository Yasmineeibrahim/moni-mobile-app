import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/scan_entry.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/white_card.dart';

class ScanCard extends StatelessWidget {
  final ScanEntry entry;
  final double top;
  final VoidCallback? onTap;

  const ScanCard({
    super.key,
    required this.entry,
    required this.top,
    this.onTap,
  });

  static const _dir = 'Library';

  @override
  Widget build(BuildContext context) {
    final stat = interStyle(16, FontWeight.w600, AppColors.ink, line: 19);
    return WhiteCard(
      left: 28,
      top: top,
      width: 337,
      height: 104,
      radius: 30,
      border: null,
      shadow: const BoxShadow(
          color: Color(0x10000000), blurRadius: 28, offset: Offset(0, 10)),
      onTap: onTap,
      child: Stack(
        children: [
          Positioned(
            left: 15,
            top: 10,
            width: 118,
            height: 84,
            child: Image.asset('lib/assets/images/$_dir/${entry.thumb}',
                fit: BoxFit.contain, filterQuality: FilterQuality.high),
          ),
          Positioned(
            left: 151,
            top: 17,
            child: Text(entry.date,
                style: interStyle(24, FontWeight.w700, AppColors.ink,
                    line: 29, ls: -0.01)),
          ),
          const FigmaImage('$_dir/014_ic_Icon_area.png', 150, 58, 18, 18),
          Positioned(
            left: 175,
            top: 57,
            child: Text('${entry.area} m²', style: stat),
          ),
          const FigmaImage('$_dir/015_ic_Icon_photos.png', 243, 58, 18, 18),
          Positioned(
            left: 268,
            top: 57,
            child: Text('${entry.photos}', style: stat),
          ),
          const FigmaImage('$_dir/016_ic_Icon_chevron.png', 299, 41, 22, 22),
        ],
      ),
    );
  }
}
