import 'package:flutter/material.dart';

import 'package:moni_app/core/animation/rise_in.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/folder_card.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';

class SystemScreen extends StatelessWidget {
  const SystemScreen({super.key});

  static const _folders = [
    ('Updates', 'v2.4 · Up to date', 258.0),
    ('Storage', '18 / 64 GB', 150.0),
    ('Calibration', 'Laser · 3 days ago', 258.0),
    ('Restart', 'Reboot MONI', 36.0),
  ];

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFEEEEF1), Color(0xFFF4F4F6), Color(0xFFF7F7F8)],
        stops: [0, 0.5, 1],
      ),
      backdrop: Image.asset(
        'lib/assets/images/System/001_L_BG_Decor.png',
        fit: BoxFit.cover,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
            portrait: Rect.fromLTWH(0, 55, 393, 140),
            landscape: Rect.fromLTWH(16, 4, 393, 140),
            children: [
              TitleHeader(title: [TitlePart('System')]),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(12, 200, 369, 652),
            landscape: const Rect.fromLTWH(470, 8, 369, 385),
            clip: true,
            children: [
              for (var i = 0; i < _folders.length; i++)
                Positioned.fill(
                  child: RiseIn(
                    index: i,
                    offset: 70,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        FolderCard(
                          top: 227 + 96.0 * i,
                          tab: _folders[i].$3,
                          title: _folders[i].$1,
                          value: _folders[i].$2,
                          onTap: () => debugPrint('${_folders[i].$1} pressed'),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(20, 738, 355, 85),
            landscape: Rect.fromLTWH(35, 300, 355, 85),
            children: [BottomNavBar(active: 4)],
          ),
        ],
      ),
    );
  }
}
