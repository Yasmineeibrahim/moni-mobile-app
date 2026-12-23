import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/paper_fan.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/hairline.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/report_row.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/stat_column.dart';
import 'package:moni_app/custom widgets/title_header.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  static const _recent = ['Studio 02', 'Office 03'];

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFFFFFFF),
          Color(0xFFFAF5F6),
          Color(0xFFF5F5F7),
          Color(0xFFF8EEF0),
        ],
        stops: [0, 0.35, 0.7, 1],
      ),
      backdrop: Image.asset(
        'lib/assets/images/Reports/001_L_BG_Decor.png',
        fit: BoxFit.cover,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
            portrait: Rect.fromLTWH(0, 55, 393, 140),
            landscape: Rect.fromLTWH(10, 4, 393, 140),
            children: [
              TitleHeader(title: [TitlePart('Reports')]),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(20, 168, 355, 240),
            landscape: Rect.fromLTWH(40, 146, 355, 240),
            children: [
              PaperFan(
                file: 'Reports/012_L_OB_Report_stack.png',
                left: 88,
                top: 180,
                size: 220,
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 384, 355, 262),
            landscape: const Rect.fromLTWH(440, 0, 355, 255),
            children: [
              Positioned(
                left: 32,
                top: 390,
                child: Text('Latest report',
                    style: interStyle(15, FontWeight.w400, AppColors.label,
                        line: 20, ls: -0.01)),
              ),
              const FigmaImage(
                  'Reports/013_L_OB_PDF_icon.png', 32, 410, 26, 32),
              Positioned(
                left: 73,
                top: 406,
                child: Text('Villa 01',
                    style: interStyle(32, FontWeight.w700, AppColors.ink,
                        line: 38, ls: -0.02)),
              ),
              const Hairline(left: 30, top: 454, width: 337),
              const StatColumn(
                  centerX: 86,
                  top: 460,
                  value: '124 m²',
                  label: 'Area',
                  labelSize: 14),
              const Hairline(left: 142, top: 466, height: 36),
              const StatColumn(
                  centerX: 198,
                  top: 460,
                  value: '6',
                  label: 'Rooms',
                  labelSize: 14),
              const Hairline(left: 255, top: 466, height: 36),
              const StatColumn(
                  centerX: 311,
                  top: 460,
                  value: '94',
                  label: 'Photos',
                  labelSize: 14),
              const Hairline(left: 30, top: 510, width: 337),
              Positioned(
                left: 32,
                top: 522,
                child: Text('Recent reports',
                    style: interStyle(19, FontWeight.w700, AppColors.ink,
                        line: 24, ls: -0.01)),
              ),
              for (var i = 0; i < _recent.length; i++) ...[
                if (i > 0) Hairline(left: 30, top: 554 + 42.0 * i, width: 337),
                ReportRow(
                  top: 554 + 44.0 * i,
                  name: _recent[i],
                  onOpen: () => debugPrint('Open ${_recent[i]}'),
                  onDownload: () => debugPrint('Download ${_recent[i]}'),
                ),
              ],
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 656, 355, 75),
            landscape: const Rect.fromLTWH(440, 258, 355, 52),
            children: [
              Positioned(
                left: 30,
                top: 666,
                child: PillButton(
                  label: 'View report',
                  icon: Icons.description_outlined,
                  style: PillStyle.red,
                  onTap: () => debugPrint('View report pressed'),
                ),
              ),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(20, 738, 355, 85),
            landscape: Rect.fromLTWH(455, 312, 355, 80),
            children: [BottomNavBar(active: 3)],
          ),
        ],
      ),
    );
  }
}
