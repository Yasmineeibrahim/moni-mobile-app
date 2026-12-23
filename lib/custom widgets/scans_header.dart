import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/circle_button.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/scans_title.dart';
import 'package:moni_app/custom widgets/segment_switch.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/viewing/cubits/viewing_cubit.dart';
import 'package:moni_app/viewing/screens/scan_options_screen.dart';
import 'package:moni_app/viewing/screens/scans_2d_screen.dart';
import 'package:moni_app/viewing/screens/scans_3d_screen.dart';

class ScansHeader extends StatelessWidget {
  final int view;

  const ScansHeader({super.key, required this.view});

  static const _left = 211.0;
  static const _width = 155.0;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ViewingCubit>();
    final s = context.watch<ViewingCubit>().state;

    return Positioned.fill(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const TitleHeader(),
          ScansTitle(ghost: view == 0 ? '2D' : '3D'),
          Positioned(
            left: _left,
            top: 121,
            child: PillButton(
              label: 'Live',
              icon: Icons.circle,
              iconSize: 9,
              style: s.live ? PillStyle.tint : PillStyle.white,
              width: _width,
              height: 36,
              fontSize: 15,
              weight: FontWeight.w500,
              pad: 14,
              spread: true,
              onTap: cubit.toggleLive,
            ),
          ),
          Positioned(
            left: _left,
            top: 167,
            child: PillButton(
              label: 'Walls',
              icon: Icons.view_in_ar_outlined,
              iconSize: 18,
              style: s.walls ? PillStyle.tint : PillStyle.white,
              width: _width,
              height: 36,
              fontSize: 15,
              weight: FontWeight.w500,
              pad: 12,
              spread: true,
              onTap: cubit.toggleWalls,
            ),
          ),
          Positioned(
            left: _left,
            top: 213,
            child: PillButton(
              label: 'Clean Map',
              icon: Icons.visibility_off_outlined,
              iconSize: 18,
              style: s.cleanMap ? PillStyle.tint : PillStyle.white,
              width: _width,
              height: 36,
              fontSize: 15,
              weight: FontWeight.w500,
              pad: 12,
              spread: true,
              onTap: cubit.toggleCleanMap,
            ),
          ),
          Positioned(
            left: _left,
            top: 259,
            child: PillButton(
              label: 'Calibrate laser',
              icon: Icons.gps_fixed,
              iconSize: 18,
              style: PillStyle.outline,
              width: _width,
              height: 37,
              fontSize: 15,
              weight: FontWeight.w500,
              pad: 12,
              spread: true,
              onTap: cubit.calibrate,
            ),
          ),
          SegmentSwitch(
            left: 21,
            top: 253,
            width: 124,
            height: 40,
            labels: const ['2D', '3D'],
            icons: const [null, Icons.view_in_ar_outlined],
            index: view,
            fontSize: 15,
            onChanged: (i) {
              if (i == view) return;
              Navigator.of(context).pushReplacement(fadeRoute(
                  i == 0 ? const Scans2dScreen() : const Scans3dScreen()));
            },
          ),
          Positioned(
            left: 151,
            top: 256,
            child: CircleButton(
              icon: Icons.more_horiz,
              size: 32,
              onTap: () {
                cubit.openSheet();
                Navigator.of(context)
                    .push(sheetRoute(const ScanOptionsScreen()))
                    .then((_) => cubit.closeSheet());
              },
            ),
          ),
        ],
      ),
    );
  }
}
