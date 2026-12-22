import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/screens/wifi_setup_screen.dart';
import 'package:moni_app/core/animation/animated_check.dart';
import 'package:moni_app/core/animation/dot_wave.dart';
import 'package:moni_app/core/animation/signal_rings.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

class ConnectedScreen extends StatelessWidget {
  const ConnectedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneCanvas(
      background: AppColors.white,
      gradient: AppColors.successGlow,
      designSize: const Size(834, 1194),
      backdrop: const Align(
        alignment: Alignment.bottomCenter,
        child: FractionallySizedBox(
          widthFactor: 1,
          heightFactor: 0.565,
          child: DotWave(
            centerX: 487 / 834,
            turns: 1.8,
            intensity: 1.6,
            rows: 26,
            cols: 32,
          ),
        ),
      ),
      landscapeBackdrop: const Align(
        alignment: Alignment.bottomLeft,
        child: FractionallySizedBox(
          widthFactor: 0.6,
          heightFactor: 0.6,
          child: DotWave(
            centerX: 0.45,
            turns: 1.8,
            intensity: 1.6,
            rows: 26,
            cols: 32,
          ),
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 60, 900, 1040),
              landscape: Rect.fromLTWH(0, 0, 597, 834),
              clip: true,
              feather: 0.05,
              children: [
                Positioned(
                  left: 97,
                  top: 259,
                  width: 780,
                  child: ShaderMask(
                    blendMode: BlendMode.dstIn,
                    shaderCallback: (bounds) => const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.white, Colors.white, Colors.transparent],
                      stops: [0, 0.6, 0.8],
                    ).createShader(bounds),
                    child: Image.asset(
                      'assets/images/Connected/003_p_Robot.png',
                      width: 780,
                      fit: BoxFit.fitWidth,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
                const Positioned(
                  left: 0,
                  top: 0,
                  width: 834,
                  height: 560,
                  child: SignalRings(),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(150, 860, 534, 150),
              landscape: Rect.fromLTWH(627, 230, 534, 150),
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: 872,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(right: 16, top: 6),
                            child: AnimatedCheck(size: 56),
                          ),
                          Text(
                            'Successful',
                            style: inter(
                                65, FontWeight.w600, AppColors.successRed,
                                line: 65, ls: -2 / 65),
                          ),
                        ],
                      ),
                      Text(
                        'CONNECTION',
                        style: inter(65, FontWeight.w700, Colors.black,
                            line: 65, ls: -2 / 65),
                      ),
                    ],
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(110, 1010, 614, 75),
              landscape: Rect.fromLTWH(597, 395, 597, 75),
              children: [
                Positioned(
                  left: 110,
                  right: 110,
                  top: 1018,
                  child: Text(
                    'The robot is connected successfully and ready to operate!',
                    textAlign: TextAlign.center,
                    style: inter(24, FontWeight.w300, AppColors.successText,
                        line: 28.8),
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(218, 1100, 398, 80),
              landscape: Rect.fromLTWH(697, 500, 398, 80),
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 20,
                  child: Center(
                    child: SizedBox(
                      width: 378,
                      child: FittedBox(
                        child: PrimaryButton(
                          label: 'Lets Get Started!',
                          onTap: () => Navigator.of(context).pushReplacement(
                              fadeRoute(const WifiSetupScreen())),
                        ),
                      ),
                    ),
                  ),
                ),
              ]),
        ],
      ),
    );
  }
}
