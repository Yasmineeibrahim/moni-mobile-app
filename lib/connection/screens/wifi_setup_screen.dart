import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/animation/wifi_spin_3d.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';
import 'package:moni_app/connection/screens/connecting_screen.dart';

// ---------------------------------------------------------------------------
// Screen 12: Wi-Fi Setup   (Figma: "iPhone 14 & 15 Pro - 12")
// ---------------------------------------------------------------------------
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

  Widget _networkRow(int i, int selectedIndex) {
    final selected = i == selectedIndex;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => context.read<ConnectionCubit>().selectNetwork(i),
      child: SizedBox(
        height: 66,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 18),
          child: Row(
            children: [
              Icon(Icons.wifi,
                  size: 24,
                  color: selected ? AppColors.redBright : AppColors.ink),
              const SizedBox(width: 14),
              Expanded(
                child: Text(ConnectionCubit.networks[i],
                    style:
                        inter(20, FontWeight.w700, AppColors.ink, ls: -0.01)),
              ),
              const SizedBox(width: 14),
              const Icon(Icons.lock_outline, size: 20, color: AppColors.step),
              const SizedBox(width: 14),
              selected
                  ? const Icon(Icons.check,
                      size: 22, color: AppColors.redBright)
                  : const Icon(Icons.chevron_right,
                      size: 22, color: AppColors.step),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider() => Padding(
        padding: const EdgeInsets.only(left: 58, right: 18),
        child: Container(height: 1, color: AppColors.line),
      );

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ConnectionCubit>().state;
    return PhoneCanvas(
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
          CanvasZone(
              portrait: Rect.fromLTWH(0, 50, 393, 380),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.05,
              children: [
                art('Wi-Fi Setup/001_L_BG_Wi-Fi_glow.png', 0, 0, 393, 852),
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
                    asset: 'lib/assets/images/Wi-Fi Setup/016_L_OB_Wi-Fi_icon.png',
                    axis: 0.545,
                  ),
                ),
                robotStatus(
                    left: 29,
                    top: 66,
                    gap: 16,
                    wifiSize: 22,
                    signalSize: 24,
                    batterySize: 26,
                    wifiOff: true,
                    alertDot: true),
                stopPillSmall(),
                Positioned(
                  left: 29,
                  top: 136,
                  child: Text.rich(
                    richLines(
                      const [
                        [Seg('Wi-Fi')],
                        [Seg('Setup', red: true)],
                      ],
                      inter(52, FontWeight.w700, AppColors.ink,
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
                    style: inter(18, FontWeight.w400, AppColors.body,
                        line: 24, ls: -0.005),
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(18, 423, 357, 400),
              landscape: Rect.fromLTWH(426, 0, 426, 393),
              children: [
                // Network list (Figma: x 26, y 431, 338 wide)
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
                          if (i > 0) _divider(),
                          _networkRow(i, state.selectedNetwork),
                        ],
                      ],
                    ),
                  ),
                ),
                // Password field (Figma: x 26, y 649, 338 x 60)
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
                            style: inter(17, FontWeight.w400, AppColors.ink),
                            cursorColor: AppColors.red,
                            decoration: InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                              hintText: 'Password',
                              hintStyle:
                                  inter(17, FontWeight.w400, AppColors.hint),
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
                  child: PrimaryButton(label: 'Join', onTap: _join),
                ),
              ]),
        ],
      ),
    );
  }
}
