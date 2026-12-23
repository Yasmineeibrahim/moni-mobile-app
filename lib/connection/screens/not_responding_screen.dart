import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/core/animation/dot_spinner.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/core/utils/red_title.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';

class NotRespondingScreen extends StatefulWidget {
  const NotRespondingScreen({super.key});

  @override
  State<NotRespondingScreen> createState() => _NotRespondingScreenState();
}

class _NotRespondingScreenState extends State<NotRespondingScreen>
    with TickerProviderStateMixin {
  late final AnimationController _glow = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600))
    ..repeat(reverse: true);
  late final Animation<double> _glowOpacity = Tween(begin: 0.35, end: 1.0)
      .animate(CurvedAnimation(parent: _glow, curve: Curves.easeInOut));
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 4), () {
      if (!mounted) return;
      context.read<ConnectionCubit>().resetStatus();
      if (Navigator.of(context).canPop()) Navigator.of(context).pop();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      lightStatusBar: true,
      background: AppColors.darkCanvas,
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF2A2A2D), Color(0xFF232326), AppColors.darkCanvas],
        stops: [0, 0.5, 1],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
              portrait: Rect.fromLTWH(0, 60, 393, 400),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                FigmaImage(
                    'Not Responding/001_L_BG_Red_aura.png', 0, 0, 393, 852),
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.5,
                    child: Stack(children: [
                      FigmaImage('Not Responding/002a_L_Robot_Body.png', 0, 0,
                          393, 852),
                    ]),
                  ),
                ),
                Positioned.fill(
                  child: FadeTransition(
                    opacity: _glowOpacity,
                    child: Stack(children: [
                      FigmaImage('Not Responding/002d_L_Red_Line_Glow.png', 0,
                          0, 393, 852),
                    ]),
                  ),
                ),
                FigmaImage(
                    'Not Responding/002c_L_Red_Line.png', 0, 0, 393, 852),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(0, 480, 393, 125),
              landscape: Rect.fromLTWH(430, 60, 393, 125),
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: 488,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text.rich(
                        redTitle(
                          const [
                            [TitlePart('MONI')],
                            [TitlePart('Not Responding', red: true)],
                          ],
                          interStyle(42, FontWeight.w700, AppColors.white,
                              line: 46, ls: -0.025),
                          red: AppColors.alertRed,
                        ),
                        textAlign: TextAlign.center,
                        softWrap: false,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'It might be starting up.\nPlease wait a moment.',
                        textAlign: TextAlign.center,
                        style: interStyle(
                            21, FontWeight.w400, AppColors.lightText,
                            line: 28, ls: -0.01),
                      ),
                    ],
                  ),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(140, 690, 113, 113),
              landscape: Rect.fromLTWH(585, 250, 113, 113),
              children: [
                Positioned(
                  left: 154.5,
                  top: 702,
                  child: const DotSpinner(),
                ),
              ]),
        ],
      ),
    );
  }
}
