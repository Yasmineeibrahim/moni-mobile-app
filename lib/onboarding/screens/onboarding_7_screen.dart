import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/screens/connect_screen.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/onboarding/screens/onboarding_1_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_2_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_3_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_4_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_5_screen.dart';
import 'package:moni_app/onboarding/screens/onboarding_6_screen.dart';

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
    return ScreenFrame(
      child: Stack(
        children: [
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
          ScreenSection(
              portrait: Rect.fromLTWH(319, 72, 70, 44),
              landscape: Rect.fromLTWH(772, 8, 70, 44),
              children: [
                Positioned(
                  left: 331 - 12,
                  top: 84 - 12,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _goTo(_slides.length - 1),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text('Skip',
                          style:
                              interStyle(16, FontWeight.w500, AppColors.ink)),
                    ),
                  ),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(25, 766, 140, 32),
              landscape: Rect.fromLTWH(451, 341, 140, 32),
              children: [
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
          ScreenSection(
              portrait: Rect.fromLTWH(293, 758, 72, 62),
              landscape: Rect.fromLTWH(762, 320, 72, 62),
              children: [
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
