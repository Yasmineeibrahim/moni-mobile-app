import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/project_tile.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/search_box.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/scanning/screens/capture_screen.dart';
import 'package:moni_app/settings/cubits/projects_cubit.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProjectsCubit>();
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFFFFFFF),
          Color(0xFFFAFAFB),
          Color(0xFFF3F3F5),
          Color(0xFFEDEDF0),
        ],
        stops: [0, 0.35, 0.7, 1],
      ),
      backdrop: Image.asset(
        'lib/assets/images/Projects/001_L_BG_Decor.png',
        fit: BoxFit.cover,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
            portrait: const Rect.fromLTWH(0, 55, 393, 200),
            landscape: const Rect.fromLTWH(16, 4, 393, 200),
            children: [
              const TitleHeader(title: [TitlePart('Projects')]),
              SearchBox(
                top: 200,
                hint: 'Search projects',
                onChanged: cubit.search,
                onFilter: cubit.filter,
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(18, 256, 357, 380),
            landscape: const Rect.fromLTWH(452, 8, 357, 380),
            children: [
              BlocBuilder<ProjectsCubit, String>(
                builder: (context, _) {
                  final shown = cubit.shown;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      for (var i = 0; i < shown.length; i++)
                        ProjectTile(
                          key: ValueKey(shown[i].name),
                          entry: shown[i],
                          left: 28 + 175.0 * (i % 2),
                          top: 264 + 178.0 * (i ~/ 2),
                          onTap: () => cubit.open(shown[i]),
                          onMore: () => cubit.more(shown[i]),
                        ),
                      if (shown.isEmpty)
                        Positioned(
                          left: 28,
                          top: 300,
                          width: 337,
                          child: Text('No projects found',
                              textAlign: TextAlign.center,
                              style: interStyle(
                                  17, FontWeight.w500, AppColors.label)),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 650, 355, 80),
            landscape: const Rect.fromLTWH(35, 226, 355, 80),
            children: [
              Positioned(
                left: 28,
                top: 660,
                child: PillButton(
                  label: 'New project',
                  style: PillStyle.red,
                  icon: Icons.add_rounded,
                  iconSize: 24,
                  gap: 14,
                  width: 337,
                  onTap: () => Navigator.of(context)
                      .push(fadeRoute(const CaptureScreen())),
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
