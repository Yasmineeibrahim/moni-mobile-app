import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/model_sway.dart';
import 'package:moni_app/core/models/project_entry.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class ProjectTile extends StatelessWidget {
  final ProjectEntry entry;
  final double left;
  final double top;
  final VoidCallback? onTap;
  final VoidCallback? onMore;

  const ProjectTile({
    super.key,
    required this.entry,
    required this.left,
    required this.top,
    this.onTap,
    this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
      left: left,
      top: top,
      width: 161,
      height: 166,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            top: 0,
            width: 161,
            height: 130,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFF7F7F9), Color(0xFFE8E8ED)],
                  ),
                  border: Border.all(color: AppColors.white, width: 1.5),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x12000000),
                        blurRadius: 18,
                        offset: Offset(0, 8)),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.5, bottom: 8.5),
                  child: ModelSway(
                    child: Image.asset(
                      'lib/assets/images/Projects/${entry.art}',
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 5,
            top: 140,
            child: Text(entry.name,
                style: interStyle(18, FontWeight.w700, AppColors.ink,
                    line: 22, ls: -0.01)),
          ),
          Positioned(
            left: 128,
            top: 132,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onMore,
              child: const Padding(
                padding: EdgeInsets.all(6),
                child: Icon(Icons.more_horiz_rounded,
                    size: 24, color: AppColors.ink),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
