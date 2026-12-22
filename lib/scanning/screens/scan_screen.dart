import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';
import 'package:moni_app/painters/hold_reveal_painter.dart';
import 'package:moni_app/scanning/cubits/scanning_cubit.dart';

// ---------------------------------------------------------------------------
// Screen 22: Scan   (Figma: "iPhone 14 & 15 Pro - 22")
// ---------------------------------------------------------------------------
class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> with TickerProviderStateMixin {
  late final AnimationController _hold;

  /// Pulls the full-screen red back after the hold completes.
  late final AnimationController _settle = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1100));

  final _buttonKey = GlobalKey();

  bool get _scanning => context.read<ScanningCubit>().state.scanning;

  @override
  void initState() {
    super.initState();
    _hold = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500))
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed && mounted && !_scanning) {
          context.read<ScanningCubit>().startScan();
          _settle.forward(from: 0);
        }
      });
    // Already scanning (e.g. came back to this screen): show the full bar.
    if (_scanning) {
      _hold.value = 1;
      _settle.value = 1;
    }
  }

  @override
  void dispose() {
    _hold.dispose();
    _settle.dispose();
    super.dispose();
  }

  void _release() {
    if (!_scanning) _hold.reverse();
  }

  Rect? _buttonRect() {
    final box = _buttonKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    return Rect.fromPoints(box.localToGlobal(Offset.zero),
        box.localToGlobal(box.size.bottomRight(Offset.zero)));
  }

  // The red button growing in its own pill shape while it is held, until it
  // fills the whole screen; it pulls back once scanning has started.
  Widget _holdReveal() {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: Listenable.merge([_hold, _settle]),
          builder: (context, _) {
            final back = Curves.easeInOutCubic
                .transform(const Interval(0.3, 1).transform(_settle.value));
            final progress = _hold.value * (1 - back);
            if (progress <= 0) return const SizedBox.shrink();
            final label = _settle.value > 0 ? 'Scan started' : 'Keep holding…';
            final textOpacity =
                ((progress - 0.35) / 0.35).clamp(0.0, 1.0).toDouble();
            return Material(
              type: MaterialType.transparency,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CustomPaint(
                    painter: HoldRevealPainter(
                        from: _buttonRect(), progress: progress),
                  ),
                  Center(
                    child: Opacity(
                      opacity: textOpacity,
                      child: Text(label,
                          style: inter(26, FontWeight.w700, AppColors.white,
                              ls: -0.02)),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final done = context.watch<ScanningCubit>().state.scanning;
    return Stack(
      children: [
        PhoneCanvas(
          gradient: AppColors.lightScreen,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CanvasZone(
                  portrait: Rect.fromLTWH(0, 250, 393, 300),
                  landscape: Rect.fromLTWH(0, 0, 426, 393),
                  clip: true,
                  feather: 0.06,
                  children: [
                    art('Scan/001_L_BG_Glow.png', 0, 0, 393, 852),
                  ]),
              CanvasZone(
                  portrait: Rect.fromLTWH(0, 55, 393, 290),
                  landscape: Rect.fromLTWH(426, 0, 426, 255),
                  children: [
                    robotStatus(onlineDot: true, greenBattery: true),
                    stopPillSmall(top: 68, onTap: () => openOnHold(context)),
                    // Big "SCAN" word with a grey-to-red fade
                    Positioned(
                      left: 30,
                      top: 141,
                      width: 335,
                      height: 200,
                      child: ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (r) => const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF5E5E63), AppColors.redBright],
                        ).createShader(r),
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: Text(
                            'SCAN',
                            style: GoogleFonts.anton(
                                fontSize: 200,
                                height: 1,
                                color: AppColors.white),
                          ),
                        ),
                      ),
                    ),
                  ]),
              CanvasZone(
                  portrait: Rect.fromLTWH(0, 250, 393, 300),
                  landscape: Rect.fromLTWH(0, 0, 426, 393),
                  children: [
                    artW('Scan/012_L_OB_House_model.png', 0, 262, 393),
                  ]),
              CanvasZone(
                  portrait: Rect.fromLTWH(20, 618, 355, 105),
                  landscape: Rect.fromLTWH(461, 268, 355, 105),
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 626,
                      child: Text(
                        done
                            ? 'MONI is scanning…'
                            : 'Press & Hold to start scanning',
                        textAlign: TextAlign.center,
                        style: inter(18, FontWeight.w600, AppColors.ink,
                            ls: -0.01),
                      ),
                    ),
                    // Red "Press & Hold" button (Figma: x 29, y 662, 338 x 56).
                    // While held, a light bar fills it; when full, scanning starts.
                    Positioned(
                      left: 29,
                      top: 662,
                      width: 338,
                      height: 56,
                      child: GestureDetector(
                        key: _buttonKey,
                        onTapDown: (_) {
                          if (!done) _hold.forward();
                        },
                        onTapUp: (_) => _release(),
                        onTapCancel: _release,
                        child: AnimatedBuilder(
                          animation: _hold,
                          builder: (context, _) {
                            return Container(
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                gradient: AppColors.primaryGradient,
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: const [
                                  BoxShadow(
                                      color: AppColors.buttonShadow,
                                      blurRadius: 10,
                                      offset: Offset(0, 8)),
                                ],
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Positioned.fill(
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: FractionallySizedBox(
                                        widthFactor: _hold.value,
                                        heightFactor: 1,
                                        child: const ColoredBox(
                                            color: Color(0x33FFFFFF)),
                                      ),
                                    ),
                                  ),
                                  Text(done ? 'Scanning…' : 'Press & Hold',
                                      style: inter(
                                          17, FontWeight.w600, AppColors.white,
                                          ls: -0.01)),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ]),
            ],
          ),
        ),
        _holdReveal(),
      ],
    );
  }
}
