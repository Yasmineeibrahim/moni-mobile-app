import 'package:flutter/material.dart';

import 'package:moni_app/core/models/camera_mode.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/camera_card.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/segment_switch.dart';
import 'package:moni_app/custom widgets/mode_switcher.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/title_header.dart';

class EyesScreen extends StatefulWidget {
  const EyesScreen({super.key});

  @override
  State<EyesScreen> createState() => _EyesScreenState();
}

class _EyesScreenState extends State<EyesScreen> with TickerProviderStateMixin {
  CameraMode _view = CameraMode.colour;

  late final AnimationController _pulse = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1800))
    ..repeat(reverse: true);

  late final AnimationController _refreshSpin = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 700));

  @override
  void dispose() {
    _pulse.dispose();
    _refreshSpin.dispose();
    super.dispose();
  }

  void _refresh() {
    debugPrint('Eyes: refresh ${_view.name} camera');
    _refreshSpin.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFF1F1F3), Colors.white],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
              portrait: Rect.fromLTWH(0, 400, 393, 452),
              landscape: Rect.fromLTWH(426, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                FigmaImage('Eyes/001_L_BG_Glow_clean.png', 0, 0, 393, 852),
              ]),
          const ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 165),
              landscape: Rect.fromLTWH(16, 4, 393, 165),
              children: [
                TitleHeader(
                    title: [TitlePart('Eyes')],
                    subtitle: 'See what MONI sees.'),
                ModeSwitcher(active: 2, left: 260, top: 142),
              ]),
          ScreenSection(
              portrait: const Rect.fromLTWH(20, 226, 355, 56),
              landscape: const Rect.fromLTWH(35, 182, 355, 56),
              children: [
                SegmentSwitch(
                  left: 29,
                  top: 232,
                  width: 338,
                  height: 44,
                  labels: const ['Colour', 'Depth'],
                  index: _view.index,
                  onChanged: (i) =>
                      setState(() => _view = CameraMode.values[i]),
                ),
              ]),
          ScreenSection(
              portrait: const Rect.fromLTWH(14, 280, 365, 462),
              landscape: const Rect.fromLTWH(440, 6, 400, 381),
              children: [
                CameraCard(
                  view: _view,
                  pulse: _pulse,
                  refreshSpin: _refreshSpin,
                  onRefresh: _refresh,
                ),
              ]),
          const ScreenSection(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(35, 300, 355, 85),
              children: [
                BottomNavBar(active: 1),
              ]),
        ],
      ),
    );
  }
}
