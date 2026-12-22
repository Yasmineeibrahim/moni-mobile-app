import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/survey_wireframe.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';
import 'package:moni_app/home/cubits/home_cubit.dart';

// ---------------------------------------------------------------------------
// Screen 13: Home / Welcome Back   (Figma: "iPhone 14 & 15 Pro - 13")
// ---------------------------------------------------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _stopPillBig(BuildContext context) {
    return Positioned(
      left: 255,
      top: 65,
      child: GestureDetector(
        onTap: () => openOnHold(context),
        child: Container(
          width: 112,
          height: 42,
          decoration: BoxDecoration(
            gradient: AppColors.stopGradient,
            borderRadius: BorderRadius.circular(21),
            boxShadow: const [
              BoxShadow(
                  color: AppColors.redShadow,
                  blurRadius: 16,
                  offset: Offset(0, 6)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shield_outlined,
                  size: 22, color: AppColors.white),
              const SizedBox(width: 8),
              Text('STOP',
                  style: inter(17, FontWeight.w700, AppColors.white, ls: 0.02)),
            ],
          ),
        ),
      ),
    );
  }

  /// The New Survey card image holds the card, text and glow. The wireframe
  /// is drawn on top in a loop, then the arrow button. Figma card: x 29,
  /// y 218, 338 x 216. A tap area sits on top of the card itself.
  List<Widget> _newSurveyCard(BuildContext context) {
    return [
      art('Home/008_L_OB_New_Survey.png', 0, 199.7, 393, 280),
      const Positioned(
        left: 29,
        top: 218,
        width: 338,
        height: 216,
        child: SurveyWireframe(),
      ),
      Positioned(
        left: 296.7,
        top: 364,
        width: 52,
        height: 52,
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                  color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 4)),
            ],
          ),
          child: const Icon(Icons.arrow_forward_rounded,
              size: 26, color: Color(0xFF111111)),
        ),
      ),
      Positioned(
        left: 29,
        top: 218,
        width: 338,
        height: 216,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => goTab(context, 2),
        ),
      ),
    ];
  }

  Widget _card({
    required double left,
    required double top,
    required double width,
    required double height,
    required Widget child,
    double radius = 22,
    VoidCallback? onTap,
  }) {
    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.cardBorder),
            borderRadius: BorderRadius.circular(radius),
            boxShadow: const [
              BoxShadow(
                  color: AppColors.cardShadow,
                  blurRadius: 24,
                  offset: Offset(0, 8)),
            ],
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _actionCard(BuildContext context, double left, String title,
      String sub, String iconFile, int tab) {
    return _card(
      left: left,
      top: 450,
      width: 162,
      height: 166,
      onTap: () => goTab(context, tab),
      child: Stack(
        children: [
          Positioned(
            left: 17,
            top: 17,
            child: Text(title,
                style: inter(26, FontWeight.w700, AppColors.ink, ls: -0.025)),
          ),
          Positioned(
            left: 17,
            top: 53,
            child: Text(sub,
                style: inter(15, FontWeight.w400, AppColors.muted, ls: -0.005)),
          ),
          // Exported Figma icon (58 x 58)
          art(iconFile, 84, 89, 58, 58),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PhoneCanvas(
      gradient: AppColors.lightScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 55, 393, 385),
              landscape: Rect.fromLTWH(0, 4, 426, 385),
              children: [
                robotStatus(
                    left: 29,
                    top: 66,
                    gap: 16,
                    wifiSize: 22,
                    signalSize: 24,
                    batterySize: 26,
                    signalBars: true),
                _stopPillBig(context),
                Positioned(
                  left: 29,
                  top: 120,
                  child: Text('Welcome Back',
                      style: inter(34, FontWeight.w700, AppColors.ink,
                          line: 40, ls: -0.03)),
                ),
                Positioned(
                  left: 29,
                  top: 162,
                  child: Text('Ready for a new survey?',
                      style: inter(18, FontWeight.w400, AppColors.muted,
                          line: 24, ls: -0.005)),
                ),
                Positioned(
                  left: 29,
                  top: 196,
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                        color: AppColors.redBright,
                        borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                ..._newSurveyCard(context),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(18, 440, 357, 385),
              landscape: Rect.fromLTWH(426, 4, 426, 385),
              children: [
                _actionCard(context, 29, 'Drive', 'Control movement',
                    'Home/010_ic_Icon.png', 1),
                _actionCard(context, 205, 'Map', 'View & explore',
                    'Home/012_ic_Icon.png', 2),
                // Sleep card (Figma: x 29, y 632, 338 x 84)
                _card(
                  left: 29,
                  top: 632,
                  width: 338,
                  height: 84,
                  child: Stack(
                    children: [
                      const Positioned(
                        left: 19,
                        top: 24,
                        child: Icon(Icons.dark_mode_outlined,
                            size: 34, color: AppColors.redBright),
                      ),
                      Positioned(
                        left: 73,
                        top: 17,
                        child: Text('Sleep',
                            style: inter(19, FontWeight.w700, AppColors.ink,
                                ls: -0.015)),
                      ),
                      Positioned(
                        left: 73,
                        top: 43,
                        child: Text('Power saving mode',
                            style: inter(15, FontWeight.w400, AppColors.muted,
                                ls: -0.005)),
                      ),
                      Positioned(
                        left: 263,
                        top: 25,
                        child: BlocBuilder<HomeCubit, HomeState>(
                          builder: (context, state) => AppToggle(
                            value: state.sleep,
                            onChanged: context.read<HomeCubit>().setSleep,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                bottomNavBar(context, 0),
              ]),
        ],
      ),
    );
  }
}
