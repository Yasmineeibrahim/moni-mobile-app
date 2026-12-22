import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

// ---------------------------------------------------------------------------
// Screen 11: MONI Not Responding   (Figma: "iPhone 14 & 15 Pro - 11")
// ---------------------------------------------------------------------------
class NotRespondingScreen extends StatefulWidget {
  const NotRespondingScreen({super.key});

  @override
  State<NotRespondingScreen> createState() => _NotRespondingScreenState();
}

class _NotRespondingScreenState extends State<NotRespondingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat();
    // After a few seconds go back to the ID screen so you can try again.
    _timer = Timer(const Duration(seconds: 4), () {
      if (!mounted) return;
      context.read<ConnectionCubit>().resetStatus();
      if (Navigator.of(context).canPop()) Navigator.of(context).pop();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _spin.dispose();
    super.dispose();
  }

  // 8 bars of 9 x 18 around an 84 x 84 circle (Figma "OB · Spinner").
  Widget _spinner() {
    const colors = [
      AppColors.alertRed,
      Colors.white,
      Color(0xFFF9B4B8),
      Color(0xFFF5767D),
      AppColors.alertRed,
      AppColors.alertRed,
      AppColors.alertRed,
      AppColors.alertRed,
    ];
    return SizedBox(
      width: 84,
      height: 84,
      child: Stack(
        children: [
          for (var i = 0; i < 8; i++)
            Transform.rotate(
              angle: i * math.pi / 4,
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 9,
                  height: 18,
                  decoration: BoxDecoration(
                    color: colors[i],
                    borderRadius: BorderRadius.circular(4.5),
                    boxShadow: [
                      BoxShadow(
                        color: i == 1
                            ? const Color(0x8CFFD6D8)
                            : const Color(0x8CFF2A33),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PhoneCanvas(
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
          CanvasZone(
              portrait: Rect.fromLTWH(0, 60, 393, 400),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Not Responding/001_L_BG_Red_aura.png', 0, 0, 393, 852),
                art('Not Responding/002_L_OB_Illustration.png', 0, 0, 393, 852),
              ]),
          CanvasZone(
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
                        richLines(
                          const [
                            [Seg('MONI')],
                            [Seg('Not Responding', red: true)],
                          ],
                          inter(42, FontWeight.w700, AppColors.white,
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
                        style: inter(21, FontWeight.w400, AppColors.lightText,
                            line: 28, ls: -0.01),
                      ),
                    ],
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(140, 690, 113, 113),
              landscape: Rect.fromLTWH(585, 250, 113, 113),
              children: [
                Positioned(
                  left: 154.5,
                  top: 702,
                  child: RotationTransition(turns: _spin, child: _spinner()),
                ),
              ]),
        ],
      ),
    );
  }
}
