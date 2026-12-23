import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/screens/connect_screen.dart';
import 'package:moni_app/core/animation/hover_image.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/live_tag.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/settings/screens/library_screen.dart';
import 'package:moni_app/settings/screens/projects_screen.dart';
import 'package:moni_app/settings/screens/reports_screen.dart';
import 'package:moni_app/settings/screens/system_screen.dart';
import 'package:moni_app/settings/screens/vitals_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _links = [
    'Vitals',
    'Connections',
    'System',
    'Reports',
    'Library',
    'Projects',
  ];

  static const _pages = <String, Widget>{
    'Connections': ConnectRobotScreen(),
    'Reports': ReportsScreen(),
    'Library': LibraryScreen(),
    'Projects': ProjectsScreen(),
    'System': SystemScreen(),
    'Vitals': VitalsScreen(),
  };

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFEEEEF1),
          Color(0xFFF5EFF2),
          Color(0xFFFBFBFC),
          Color(0xFFFFF3F4),
        ],
        stops: [0, 0.35, 0.7, 1],
      ),
      backdrop: Image.asset(
        'lib/assets/images/Settings/001_L_BG_Decor.png',
        fit: BoxFit.cover,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
            portrait: Rect.fromLTWH(0, 55, 393, 140),
            landscape: Rect.fromLTWH(10, 4, 393, 140),
            children: [
              TitleHeader(title: [TitlePart('Settings')]),
              LiveTag(left: 263, top: 153),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(40, 185, 315, 305),
            landscape: Rect.fromLTWH(60, 150, 280, 240),
            children: [
              HoverImage(
                file: 'Settings/014_L_OB_Projects_folder.png',
                shadow: 'Settings/013_L_OB_Folder_shadow.png',
                image: Rect.fromLTWH(55, 190, 288, 275),
                shadowArea: Rect.fromLTWH(61, 437, 278, 62),
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 488, 355, 190),
            landscape: const Rect.fromLTWH(440, 60, 355, 190),
            children: [
              for (var i = 0; i < _links.length; i++)
                Positioned(
                  left: i.isEven ? 30 : 205,
                  top: 495 + 62.0 * (i ~/ 2),
                  child: PillButton(
                    label: _links[i],
                    trailing: Icons.arrow_forward,
                    trailingColor: AppColors.redBright,
                    width: 162,
                    height: 50,
                    pad: 19,
                    spread: true,
                    onTap: () {
                      final page = _pages[_links[i]];
                      if (page == null) {
                        debugPrint(
                            '${_links[i]} pressed (screen not built yet)');
                      } else {
                        Navigator.of(context).push(fadeRoute(page));
                      }
                    },
                  ),
                ),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(20, 738, 355, 85),
            landscape: Rect.fromLTWH(455, 305, 355, 85),
            children: [BottomNavBar(active: 4)],
          ),
        ],
      ),
    );
  }
}
