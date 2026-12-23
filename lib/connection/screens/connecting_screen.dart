import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/connection/cubits/robot_connection_state.dart';
import 'package:moni_app/connection/cubits/robot_connection_status.dart';
import 'package:moni_app/connection/screens/connected_screen.dart';
import 'package:moni_app/connection/screens/not_responding_screen.dart';
import 'package:moni_app/core/animation/radar_sweep.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/core/utils/red_title.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';

class ConnectingScreen extends StatefulWidget {
  const ConnectingScreen({super.key, this.joiningWifi = false});

  final bool joiningWifi;

  @override
  State<ConnectingScreen> createState() => _ConnectingScreenState();
}

class _ConnectingScreenState extends State<ConnectingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: ConnectionCubit.connectDuration)
      ..forward();
    if (widget.joiningWifi) {
      _c.addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          Navigator.of(context).pop();
        }
      });
    } else {
      context.read<ConnectionCubit>().connect();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ConnectionCubit, RobotConnectionState>(
      listenWhen: (a, b) => !widget.joiningWifi && a.status != b.status,
      listener: (context, state) {
        if (state.status == RobotConnectionStatus.connected) {
          Navigator.of(context)
              .pushReplacement(fadeRoute(const ConnectedScreen()));
        } else if (state.status == RobotConnectionStatus.notResponding) {
          Navigator.of(context)
              .pushReplacement(fadeRoute(const NotRespondingScreen()));
        }
      },
      child: ScreenFrame(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, Color(0xFFFAFAFA), Color(0xFFF2F2F4)],
          stops: [0, 0.6, 1],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ScreenSection(
                portrait: Rect.fromLTWH(0, 150, 393, 420),
                landscape: Rect.fromLTWH(0, 0, 426, 393),
                clip: true,
                feather: 0.06,
                children: [
                  FigmaImage(
                      'Connecting/001_L_BG_Radar_glow.png', 0, 0, 388.2, 852),
                  const Positioned(
                    left: 3,
                    top: 167,
                    width: 388,
                    height: 388,
                    child: RadarSweep(),
                  ),
                ]),
            ScreenSection(
                portrait: Rect.fromLTWH(0, 558, 393, 125),
                landscape: Rect.fromLTWH(430, 80, 393, 125),
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 565,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text.rich(
                          redTitle(
                            [
                              [
                                TitlePart(widget.joiningWifi
                                    ? 'Joining'
                                    : 'Connecting to')
                              ],
                              [
                                TitlePart(
                                    widget.joiningWifi ? 'Wi-Fi…' : 'MONI…',
                                    red: true)
                              ],
                            ],
                            interStyle(40, FontWeight.w700, AppColors.ink,
                                line: 42, ls: -0.02),
                          ),
                          textAlign: TextAlign.center,
                          softWrap: false,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.joiningWifi
                              ? 'Connecting MONI to your network…'
                              : 'Scanning surroundings…',
                          textAlign: TextAlign.center,
                          style: interStyle(
                              19, FontWeight.w400, AppColors.muted,
                              line: 24, ls: -0.005),
                        ),
                      ],
                    ),
                  ),
                ]),
            ScreenSection(
                portrait: Rect.fromLTWH(35, 708, 345, 34),
                landscape: Rect.fromLTWH(455, 225, 345, 34),
                children: [
                  Positioned(
                    left: 39,
                    top: 718,
                    child: AnimatedBuilder(
                      animation: _c,
                      builder: (context, _) {
                        final t = Curves.easeInOut.transform(_c.value);
                        return Row(
                          children: [
                            SizedBox(
                              width: 250,
                              height: 12,
                              child: Stack(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.track,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                  Container(
                                    width: 250 * t,
                                    height: 12,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(colors: [
                                        AppColors.redGlow,
                                        AppColors.red,
                                      ]),
                                      borderRadius: BorderRadius.circular(6),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: AppColors.redShadow,
                                          blurRadius: 10,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            SizedBox(
                              width: 70,
                              child: Text(
                                '${(t * 100).round()}%',
                                maxLines: 1,
                                softWrap: false,
                                style: interStyle(
                                    22, FontWeight.w700, AppColors.ink,
                                    ls: -0.01),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ]),
          ],
        ),
      ),
    );
  }
}
