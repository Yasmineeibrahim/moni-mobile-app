import 'package:flutter/material.dart';

import 'package:moni_app/core/models/distances.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/distance_chip.dart';
import 'package:moni_app/custom widgets/mode_switcher.dart';
import 'package:moni_app/custom widgets/radar_legend.dart';
import 'package:moni_app/custom widgets/nearby_radar.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/title_header.dart';

class NearbyScreen extends StatefulWidget {
  const NearbyScreen({super.key});

  @override
  State<NearbyScreen> createState() => _NearbyScreenState();
}

class _NearbyScreenState extends State<NearbyScreen>
    with SingleTickerProviderStateMixin {
  final Distances _readings = Distances.sample;

  late final AnimationController _sweep = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 4000))
    ..repeat();

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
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
              portrait: Rect.fromLTWH(0, 250, 393, 400),
              landscape: Rect.fromLTWH(426, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                FigmaImage('Nearby/001_L_BG_Glow_clean.png', 0, 0, 393, 852),
              ]),
          const ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 165),
              landscape: Rect.fromLTWH(16, 4, 393, 165),
              children: [
                TitleHeader(
                    title: [TitlePart('Nearby')],
                    subtitle: "What's around MONI."),
                ModeSwitcher(active: 3, left: 262, top: 143),
              ]),
          ScreenSection(
              portrait: const Rect.fromLTWH(8, 258, 377, 370),
              landscape: const Rect.fromLTWH(440, 8, 400, 377),
              children: [
                NearbyRadar(sweep: _sweep),
                DistanceChip(
                    left: 164,
                    top: 265,
                    side: 'Front',
                    metres: _readings.front),
                DistanceChip(
                    left: 13, top: 415, side: 'Left', metres: _readings.left),
                DistanceChip(
                    left: 314,
                    top: 415,
                    side: 'Right',
                    metres: _readings.right),
                DistanceChip(
                    left: 164, top: 565, side: 'Back', metres: _readings.back),
              ]),
          ScreenSection(
              portrait: const Rect.fromLTWH(20, 632, 355, 64),
              landscape: const Rect.fromLTWH(35, 196, 355, 64),
              children: [
                RadarLegend(range: _readings.range),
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
