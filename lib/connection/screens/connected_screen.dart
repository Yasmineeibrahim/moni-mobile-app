import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/screens/wifi_setup_screen.dart';
import 'package:moni_app/core/animation/animated_check.dart';
import 'package:moni_app/core/animation/dot_wave.dart';
import 'package:moni_app/core/animation/signal_rings.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';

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
      child: Stack(
        fit: StackFit.expand,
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
                      style: inter(65, FontWeight.w600, AppColors.successRed,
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
          Positioned(
            left: 110,
            right: 110,
            top: 1018,
            child: Text(
              'The robot is connected successfully and ready to operate!',
              textAlign: TextAlign.center,
              style:
                  inter(24, FontWeight.w300, AppColors.successText, line: 28.8),
            ),
          ),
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
                    onTap: () => Navigator.of(context)
                        .pushReplacement(fadeRoute(const WifiSetupScreen())),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
