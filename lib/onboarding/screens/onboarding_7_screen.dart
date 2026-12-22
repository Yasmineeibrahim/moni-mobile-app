import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/screens/connect_screen.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';
import 'package:moni_app/onboarding/screens/onboarding_1_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_2_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_3_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_4_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_5_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_6_screen.dart';

/// The onboarding pager: swipes through onboarding 1 to 6 and adds the
/// Skip button, the dots and the Next button on top.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _slides = <Widget>[
    Onboarding1Screen(),
    Onboarding2Screen(),
    Onboarding3Screen(),
    Onboarding4Screen(),
    Onboarding5Screen(),
    Onboarding6Screen(),
  ];

  final _controller = PageController();
  int _page = 0;

  void _goTo(int i) => _controller.animateToPage(
        i,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );

  void _next() {
    if (_page < _slides.length - 1) {
      _goTo(_page + 1);
    } else {
      Navigator.of(context).push(fadeRoute(const ConnectRobotScreen()));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PhoneCanvas(
      child: Stack(
        children: [
          // Allow swiping with a mouse too (needed when testing in Chrome)
          ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {
                PointerDeviceKind.touch,
                PointerDeviceKind.mouse,
                PointerDeviceKind.trackpad,
              },
            ),
            child: PageView(
              controller: _controller,
              onPageChanged: (i) => setState(() => _page = i),
              children: _slides,
            ),
          ),

          CanvasZone(
              portrait: Rect.fromLTWH(319, 72, 70, 44),
              landscape: Rect.fromLTWH(772, 8, 70, 44),
              children: [
                // Skip (Figma: x 331, y 84, Inter Medium 16)
                Positioned(
                  left: 331 - 12,
                  top: 84 - 12,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _goTo(_slides.length - 1),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text('Skip',
                          style: inter(16, FontWeight.w500, AppColors.ink)),
                    ),
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(25, 766, 140, 32),
              landscape: Rect.fromLTWH(451, 341, 140, 32),
              children: [
                // Pagination (Figma: x 32, y 778, 6 dots of 8px, 22px apart)
                // Each dot is tappable: tap a dot to jump to that screen.
                // The padding makes the tap area bigger without moving the
                // dots (7 + 8 + 7 = 22px between dot centres, as in Figma).
                Positioned(
                  left: 32 - 7,
                  top: 778 - 12,
                  child: Row(
                    children: List.generate(_slides.length, (i) {
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _goTo(i),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 12),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  i == _page ? AppColors.red : AppColors.dotOff,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(293, 758, 72, 62),
              landscape: Rect.fromLTWH(762, 320, 72, 62),
              children: [
                // Next button (Figma: x 293, y 758, 72 x 52, radius 24)
                Positioned(
                  left: 293,
                  top: 758,
                  child: GestureDetector(
                    onTap: _next,
                    child: Container(
                      width: 72,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x40C8101E),
                            blurRadius: 9,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.arrow_forward,
                          color: AppColors.white, size: 22),
                    ),
                  ),
                ),
              ]),
        ],
      ),
    );
  }
}
