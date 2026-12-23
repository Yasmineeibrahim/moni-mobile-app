import 'package:flutter/material.dart';

import 'package:moni_app/core/animation/rise_in.dart';
import 'package:moni_app/core/models/scan_entry.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/scan_card.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/viewing/screens/scans_2d_screen.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  static const _scans = [
    ScanEntry('19.12.26', 128, 126, '013_I_Scan_thumbnail.png'),
    ScanEntry('16.12.26', 215, 192, '018_I_Scan_thumbnail.png'),
    ScanEntry('12.12.26', 342, 258, '023_I_Scan_thumbnail.png'),
    ScanEntry('08.12.26', 86, 72, '028_I_Scan_thumbnail.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFFECECF0)],
        stops: [0, 0.5, 1],
      ),
      backdrop: Image.asset(
        'lib/assets/images/Library/001_L_BG_Decor.png',
        fit: BoxFit.cover,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
            portrait: Rect.fromLTWH(0, 55, 393, 165),
            landscape: Rect.fromLTWH(16, 4, 393, 165),
            children: [
              TitleHeader(
                title: [TitlePart('Library')],
                subtitle: 'Every space you’ve captured.',
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(18, 222, 357, 476),
            landscape: const Rect.fromLTWH(452, 10, 357, 372),
            children: [
              for (var i = 0; i < _scans.length; i++)
                Positioned.fill(
                  child: RiseIn(
                    index: i,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ScanCard(
                          entry: _scans[i],
                          top: 236 + 116.0 * i,
                          onTap: () => Navigator.of(context)
                              .push(fadeRoute(const Scans2dScreen())),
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
