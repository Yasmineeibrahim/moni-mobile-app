import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/ecg_monitor.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/models/vital_entry.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/custom widgets/vital_tile.dart';

class VitalsScreen extends StatelessWidget {
  const VitalsScreen({super.key});

  static const _vitals = [
    VitalEntry('Battery', '013_ic_Icon.png', 0.86),
    VitalEntry('Motors', '014_ic_Icon.png', 0.95),
    VitalEntry('LiDAR', '015_ic_Icon.png', 1),
    VitalEntry('Camera', '016_ic_Icon.png', 1),
    VitalEntry('Heat', '017_ic_Icon.png', 0.4, dark: true),
    VitalEntry('Signal', '018_ic_Icon.png', 0.85),
    VitalEntry('Position', '019_ic_Icon.png', 0.97),
    VitalEntry('Grip', '020_ic_Icon.png', 1),
  ];

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFFCEFF1),
          Color(0xFFFEF8F9),
          Color(0xFFFFFDFD),
          Color(0xFFFEFEFE),
        ],
        stops: [0, 0.47, 0.82, 1],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
            portrait: Rect.fromLTWH(0, 55, 393, 165),
            landscape: Rect.fromLTWH(16, 4, 393, 165),
            children: [
              TitleHeader(
                title: [TitlePart('Vitals')],
                subtitle: 'Everything MONI feels.',
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 226, 355, 426),
            landscape: const Rect.fromLTWH(462, 8, 321, 385),
            children: [
              const EcgMonitor(),
              for (var i = 0; i < _vitals.length; i++)
                VitalTile(
                  entry: _vitals[i],
                  left: i.isEven ? 29 : 204,
                  top: 348 + 76.0 * (i ~/ 2),
                  onTap: () => debugPrint('${_vitals[i].name} pressed'),
                ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 648, 355, 72),
            landscape: const Rect.fromLTWH(35, 226, 355, 72),
            children: [
              Positioned(
                left: 29,
                top: 656,
                child: PillButton(
                  label: 'Clear Fault',
                  style: PillStyle.tint,
                  icon: Icons.gpp_good_outlined,
                  iconSize: 22,
                  iconColor: AppColors.redBright,
                  gap: 12,
                  width: 337,
                  height: 54,
                  fontSize: 18,
                  onTap: () => debugPrint('Clear Fault pressed'),
                ),
              ),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(20, 738, 355, 85),
            landscape: Rect.fromLTWH(35, 305, 355, 85),
            children: [BottomNavBar(active: 4)],
          ),
        ],
      ),
    );
  }
}
