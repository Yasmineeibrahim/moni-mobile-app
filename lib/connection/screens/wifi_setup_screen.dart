import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/connection/screens/connecting_screen.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/animation/wifi_spin_3d.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/core/utils/red_title.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/wifi_divider.dart';
import 'package:moni_app/custom widgets/wifi_row.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/red_button.dart';
import 'package:moni_app/custom widgets/status_icons.dart';
import 'package:moni_app/custom widgets/stop_button.dart';

class WifiSetupScreen extends StatefulWidget {
  const WifiSetupScreen({super.key});

  @override
  State<WifiSetupScreen> createState() => _WifiSetupScreenState();
}

class _WifiSetupScreenState extends State<WifiSetupScreen> {
  final _password = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _join() {
    FocusScope.of(context).unfocus();
    context.read<ConnectionCubit>().joinWifi(_password.text);
    Navigator.of(context)
        .pushReplacement(fadeRoute(const ConnectingScreen(joiningWifi: true)));
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ConnectionCubit>().state;
    return ScreenFrame(
      keepAboveKeyboard: (portrait: 715, landscape: 290),
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Color(0xFFFBFBFC), Color(0xFFF4F4F6)],
        stops: [0, 0.5, 1],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
              portrait: Rect.fromLTWH(0, 50, 393, 380),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.05,
              children: [
                FigmaImage(
                    'Wi-Fi Setup/001_L_BG_Wi-Fi_glow.png', 0, 0, 393, 852),
                const Positioned.fill(
                  child: RippleRings(
                    center: Offset(291.7, 378),
                    minRadius: 30,
                    maxRadius: 150,
                    squash: 0.25,
                    dashed: false,
                    count: 4,
                    color: AppColors.redBright,
                    maxOpacity: 0.75,
                    strokeWidth: 1.3,
                    duration: Duration(seconds: 4),
                  ),
                ),
                const Positioned(
                  left: 167,
                  top: 188,
                  width: 226,
                  height: 235.3,
                  child: WifiSpin3D(
                    asset:
                        'lib/assets/images/Wi-Fi Setup/016_L_OB_Wi-Fi_icon.png',
                    axis: 0.545,
                  ),
                ),
                StatusIcons(
                    left: 29,
                    top: 66,
                    gap: 16,
                    wifiSize: 22,
                    signalSize: 24,
                    batterySize: 26,
                    wifiOff: true,
                    alertDot: true),
                StopButton(),
                Positioned(
                  left: 29,
                  top: 136,
                  child: Text.rich(
                    redTitle(
                      const [
                        [TitlePart('Wi-Fi')],
                        [TitlePart('Setup', red: true)],
                      ],
                      interStyle(52, FontWeight.w700, AppColors.ink,
                          line: 54, ls: -0.03),
                    ),
                    softWrap: false,
                  ),
                ),
                Positioned(
                  left: 29,
                  top: 258,
                  child: Text(
                    'Connect MONI to\nyour network',
                    softWrap: false,
                    style: interStyle(18, FontWeight.w400, AppColors.body,
                        line: 24, ls: -0.005),
                  ),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(18, 423, 357, 400),
              landscape: Rect.fromLTWH(426, 0, 426, 393),
              children: [
                Positioned(
                  left: 26,
                  top: 431,
                  width: 338,
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.line),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                            color: AppColors.softShadow,
                            blurRadius: 28,
                            offset: Offset(0, 10)),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var i = 0;
                            i < ConnectionCubit.networks.length;
                            i++) ...[
                          if (i > 0) const WifiDivider(),
                          WifiRow(
                            name: ConnectionCubit.networks[i],
                            selected: i == state.selectedNetwork,
                            onTap: () => context
                                .read<ConnectionCubit>()
                                .selectNetwork(i),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 26,
                  top: 649,
                  width: 338,
                  height: 60,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.lightGrey),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                            color: Color(0x0A000000),
                            blurRadius: 18,
                            offset: Offset(0, 6)),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.key_outlined,
                            size: 22, color: AppColors.redBright),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _password,
                            obscureText: state.hidePassword,
                            style:
                                interStyle(17, FontWeight.w400, AppColors.ink),
                            cursorColor: AppColors.red,
                            decoration: InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                              hintText: 'Password',
                              hintStyle: interStyle(
                                  17, FontWeight.w400, AppColors.hint),
                            ),
                            onSubmitted: (_) => _join(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () => context
                              .read<ConnectionCubit>()
                              .togglePasswordVisibility(),
                          child: Icon(
                            state.hidePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 22,
                            color: AppColors.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 29,
                  top: 756,
                  child: RedButton(label: 'Join', onTap: _join),
                ),
              ]),
        ],
      ),
    );
  }
}
