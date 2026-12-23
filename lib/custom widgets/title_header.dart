import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/core/utils/red_title.dart';
import 'package:moni_app/custom widgets/status_icons.dart';
import 'package:moni_app/custom widgets/stop_button.dart';

class TitleHeader extends StatelessWidget {
  final List<TitlePart>? title;
  final String? subtitle;
  final bool stop;

  const TitleHeader({super.key, this.title, this.subtitle, this.stop = true});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const StatusIcons(onlineDot: true, greenBattery: true),
          if (stop) StopButton(top: 68, onTap: () => openOnHold(context)),
          if (title != null)
            Positioned(
              left: 29,
              top: 124,
              child: Text.rich(
                redTitle(
                    [title!],
                    interStyle(52, FontWeight.w700, AppColors.ink,
                        line: 62, ls: -0.03)),
                softWrap: false,
              ),
            ),
          if (subtitle != null)
            Positioned(
              left: 30,
              top: 188,
              child: Text(subtitle!,
                  softWrap: false,
                  style: interStyle(20, FontWeight.w400, AppColors.muted,
                      line: 28, ls: -0.01)),
            ),
        ],
      ),
    );
  }
}
