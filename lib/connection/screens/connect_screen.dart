import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/connection/cubits/robot_connection_state.dart';
import 'package:moni_app/connection/screens/connecting_screen.dart';
import 'package:moni_app/connection/screens/wifi_setup_screen.dart';
import 'package:moni_app/core/animation/dot_wave.dart';
import 'package:moni_app/core/animation/robot_id_tag.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/core/utils/red_title.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/red_button.dart';
import 'package:moni_app/custom widgets/id_input.dart';

class ConnectRobotScreen extends StatefulWidget {
  const ConnectRobotScreen({super.key});

  @override
  State<ConnectRobotScreen> createState() => _ConnectRobotScreenState();
}

class _ConnectRobotScreenState extends State<ConnectRobotScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller.text = context.read<ConnectionCubit>().state.robotId;
    _controller.addListener(
        () => context.read<ConnectionCubit>().setRobotId(_controller.text));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _connect() {
    if (!context.read<ConnectionCubit>().state.isIdComplete) return;
    _focus.unfocus();
    Navigator.of(context).push(fadeRoute(const ConnectingScreen()));
  }

  void _setUpWifi() {
    _focus.unfocus();
    Navigator.of(context).push(fadeRoute(const WifiSetupScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectionCubit, RobotConnectionState>(
      buildWhen: (a, b) => a.robotId != b.robotId,
      builder: (context, state) {
        return ScreenFrame(
          keepAboveKeyboard: (portrait: 695, landscape: 282),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFFDF7F8), Color(0xFFFBEFF1)],
            stops: [0, 0.6, 1],
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              ScreenSection(
                  portrait: Rect.fromLTWH(0, 240, 393, 370),
                  landscape: Rect.fromLTWH(0, 0, 426, 393),
                  clip: true,
                  feather: 0.06,
                  children: [
                    FigmaImage('Connect Your Robot/001_L_BG_Red_haze.png', 0, 0,
                        393, 852),
                    const Positioned(
                      left: 0,
                      top: 250,
                      width: 393,
                      height: 330,
                      child: DotWave(
                        centerX: 0.44,
                        turns: 1.8,
                        intensity: 1.6,
                        rows: 26,
                        cols: 32,
                      ),
                    ),
                    FigmaImage('Connect Your Robot/002_L_OB_Illustration.png',
                        0, 0, 393, 852),
                    const Positioned(
                      left: 196.7,
                      top: 396.1,
                      width: 360 * 0.525,
                      height: 170 * 0.525,
                      child: FittedBox(child: RobotIdTag()),
                    ),
                  ]),
              ScreenSection(
                  portrait: Rect.fromLTWH(0, 110, 393, 180),
                  landscape: Rect.fromLTWH(430, 24, 393, 180),
                  children: [
                    Positioned(
                      left: 28,
                      top: 122,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text.rich(
                            redTitle(
                              const [
                                [TitlePart('Connect')],
                                [
                                  TitlePart('Your '),
                                  TitlePart('Robot', red: true)
                                ],
                              ],
                              interStyle(44, FontWeight.w700, AppColors.ink,
                                  line: 44, ls: -0.025),
                            ),
                            softWrap: false,
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Enter the ID number located\nat the back of the robot.',
                            softWrap: false,
                            style: interStyle(
                                20, FontWeight.w400, AppColors.body,
                                line: 26, ls: -0.01),
                          ),
                        ],
                      ),
                    ),
                  ]),
              ScreenSection(
                  portrait: Rect.fromLTWH(40, 625, 312, 66),
                  landscape: Rect.fromLTWH(466, 212, 312, 66),
                  children: [
                    Positioned(
                        left: 50,
                        top: 631,
                        width: 292,
                        height: 54,
                        child: IdInput(
                          id: state.robotId,
                          controller: _controller,
                          focusNode: _focus,
                          onSubmitted: _connect,
                        )),
                  ]),
              ScreenSection(
                  portrait: Rect.fromLTWH(25, 730, 346, 100),
                  landscape: Rect.fromLTWH(451, 282, 346, 100),
                  children: [
                    Positioned(
                      left: 29,
                      top: 736,
                      child: RedButton(
                        label: 'Connect',
                        onTap: state.isIdComplete ? _connect : null,
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 798,
                      child: Center(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _setUpWifi,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 6),
                            child: Text(
                              'Set up Wi-Fi',
                              style: interStyle(
                                      16, FontWeight.w600, AppColors.redBright)
                                  .copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.redBright,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ]),
            ],
          ),
        );
      },
    );
  }
}
