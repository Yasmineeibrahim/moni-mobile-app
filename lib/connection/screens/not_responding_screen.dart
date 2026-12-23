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
    with TickerProviderStateMixin {
  late final AnimationController _spin;
  // Breathing glow around the red line: dim -> bright -> dim, forever.
  late final AnimationController _glow = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600))
    ..repeat(reverse: true);
  late final Animation<double> _glowOpacity = Tween(begin: 0.35, end: 1.0)
      .animate(CurvedAnimation(parent: _glow, curve: Curves.easeInOut));
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(
        // One full turn of each coin; the wave goes once around the ring.
        vsync: this, duration: const Duration(milliseconds: 2000))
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
    _glow.dispose();
    super.dispose();
  }

  // 8 "coin" dots around an 84 x 84 circle. Each coin spins on the axis that
  // points to the centre of the loader: face-on it is a full circle, edge-on
  // it is a thin line. Each coin is a step behind the one before it, so the
  // spin travels around the ring like a wave.
  static const _dotCount = 8;
  static const _dotSize = 16.0;
  static const _boxSize = 84.0;

  Widget _spinner() {
    return SizedBox(
      width: _boxSize,
      height: _boxSize,
      child: AnimatedBuilder(
        animation: _spin,
        builder: (context, _) {
          const radius = (_boxSize - _dotSize) / 2;
          return Stack(
            children: [
              for (var i = 0; i < _dotCount; i++)
                () {
                  // Where the coin sits on the ring.
                  final angle = -math.pi / 2 + i * 2 * math.pi / _dotCount;
                  // How far it has turned on its own axis.
                  final turn =
                      2 * math.pi * _spin.value - i * 2 * math.pi / _dotCount;
                  final facing = math.cos(turn); // 1 front, 0 edge, -1 back
                  // Squash across the ring direction; keep a sliver edge-on
                  // so the coin never fully disappears.
                  final squash = math.max(facing.abs(), 0.12);
                  final front = facing >= 0;
                  return Positioned(
                    left: radius + radius * math.cos(angle),
                    top: radius + radius * math.sin(angle),
                    child: Transform(
                      alignment: Alignment.center,
                      // Turn so local x points to the centre, then squash y.
                      transform: Matrix4.rotationZ(angle)
                        ..scaleByDouble(1.0, squash, 1.0, 1.0),
                      child: Opacity(
                        opacity: 0.35 + 0.65 * facing.abs(),
                        child: Container(
                          width: _dotSize,
                          height: _dotSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            // Front face bright red, back face darker red.
                            gradient: RadialGradient(
                              center: const Alignment(-0.3, -0.3),
                              colors: front
                                  ? const [Color(0xFFFF6A70), AppColors.alertRed]
                                  : const [Color(0xFFC21A22), Color(0xFF7A0E14)],
                            ),
                            boxShadow: [
                              if (facing > 0.85)
                                const BoxShadow(
                                  color: Color(0xAAFF2A33),
                                  blurRadius: 10,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }(),
            ],
          );
        },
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
                // Original single layer (white-cored outline):
                // art('Not Responding/002_L_OB_Illustration.png', 0, 0, 393, 852),
                // Robot body, dimmed.
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.5,
                    child: Stack(children: [
                      art('Not Responding/002a_L_Robot_Body.png', 0, 0, 393, 852),
                    ]),
                  ),
                ),
                // Previous glow (outline and ground line not joined):
                // art('Not Responding/002b_L_Red_Glow.png', 0, 0, 393, 852),
                // One continuous line: robot outline, down both sides, into
                // the ground line. Its glow breathes in and out non-stop.
                Positioned.fill(
                  child: FadeTransition(
                    opacity: _glowOpacity,
                    child: Stack(children: [
                      art('Not Responding/002d_L_Red_Line_Glow.png',
                          0, 0, 393, 852),
                    ]),
                  ),
                ),
                art('Not Responding/002c_L_Red_Line.png', 0, 0, 393, 852),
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
                  child: _spinner(),
                ),
              ]),
        ],
      ),
    );
  }
}
