import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/connection/screens/connecting_screen.dart';
import 'package:moni_app/connection/screens/wifi_setup_screen.dart';
import 'package:moni_app/core/animation/dot_wave.dart';
import 'package:moni_app/core/animation/robot_id_tag.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

// ---------------------------------------------------------------------------
// Screen 8: Connect Your Robot   (Figma: "iPhone 14 & 15 Pro - 8")
// ---------------------------------------------------------------------------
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

  // The 5-digit box (Figma: x 50, y 631, 292 x 54).
  Widget _idBox(String id) {
    final active = id.length < ConnectionCubit.idLength ? id.length : -1;
    const centers = [32.0, 93.0, 147.0, 201.0, 255.0];
    final children = <Widget>[
      Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xB3FFFFFF),
            border: Border.all(color: AppColors.outline, width: 1.5),
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    ];
    for (var i = 0; i < ConnectionCubit.idLength; i++) {
      final c = centers[i];
      if (i == active) {
        children.add(Positioned(
          left: c - 32,
          top: 0,
          width: 64,
          height: 54,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.redTint,
              border: Border.all(color: AppColors.red, width: 2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Container(
                width: 2,
                height: 22,
                decoration: BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.circular(1)),
              ),
            ),
          ),
        ));
      } else if (i < id.length) {
        children.add(Positioned(
          left: c - 20,
          top: 0,
          width: 40,
          height: 54,
          child: Center(
            child:
                Text(id[i], style: inter(26, FontWeight.w700, AppColors.ink)),
          ),
        ));
      } else {
        children.add(Positioned(
          left: c - 13,
          top: 36,
          width: 26,
          height: 2,
          child: DecoratedBox(
            decoration: BoxDecoration(
                color: AppColors.placeholder,
                borderRadius: BorderRadius.circular(1)),
          ),
        ));
      }
    }
    // An invisible text field on top receives the typing.
    children.add(Positioned.fill(
      child: TextField(
        controller: _controller,
        focusNode: _focus,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(ConnectionCubit.idLength),
        ],
        enableInteractiveSelection: false,
        showCursor: false,
        cursorColor: Colors.transparent,
        style: const TextStyle(color: Colors.transparent),
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: '',
        ),
        onSubmitted: (_) => _connect(),
      ),
    ));
    return Stack(children: children);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectionCubit, RobotConnectionState>(
      buildWhen: (a, b) => a.robotId != b.robotId,
      builder: (context, state) {
        return PhoneCanvas(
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
              CanvasZone(
                  portrait: Rect.fromLTWH(0, 240, 393, 370),
                  landscape: Rect.fromLTWH(0, 0, 426, 393),
                  clip: true,
                  feather: 0.06,
                  children: [
                    art('Connect Your Robot/001_L_BG_Red_haze.png', 0, 0, 393,
                        852),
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
                    art('Connect Your Robot/002_L_OB_Illustration.png', 0, 0,
                        393, 852),
                    const Positioned(
                      left: 196.7,
                      top: 396.1,
                      width: 360 * 0.525,
                      height: 170 * 0.525,
                      child: FittedBox(child: RobotIdTag()),
                    ),
                  ]),
              CanvasZone(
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
                            richLines(
                              const [
                                [Seg('Connect')],
                                [Seg('Your '), Seg('Robot', red: true)],
                              ],
                              inter(44, FontWeight.w700, AppColors.ink,
                                  line: 44, ls: -0.025),
                            ),
                            softWrap: false,
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Enter the ID number located\nat the back of the robot.',
                            softWrap: false,
                            style: inter(20, FontWeight.w400, AppColors.body,
                                line: 26, ls: -0.01),
                          ),
                        ],
                      ),
                    ),
                  ]),
              CanvasZone(
                  portrait: Rect.fromLTWH(40, 625, 312, 66),
                  landscape: Rect.fromLTWH(466, 212, 312, 66),
                  children: [
                    Positioned(
                        left: 50,
                        top: 631,
                        width: 292,
                        height: 54,
                        child: _idBox(state.robotId)),
                  ]),
              CanvasZone(
                  portrait: Rect.fromLTWH(25, 730, 346, 100),
                  landscape: Rect.fromLTWH(451, 282, 346, 100),
                  children: [
                    Positioned(
                      left: 29,
                      top: 736,
                      child: PrimaryButton(
                        label: 'Connect',
                        // Greyed out until all 5 digits are typed (as in the Figma
                        // "Disabled" button state).
                        onTap: state.isIdComplete ? _connect : null,
                      ),
                    ),
                    // "Set up Wi-Fi" link under the button.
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
                              style: inter(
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
