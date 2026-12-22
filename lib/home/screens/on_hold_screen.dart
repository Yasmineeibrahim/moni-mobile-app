import 'package:flutter/material.dart';

import 'package:moni_app/custom widgets/bottom_nav_bar.dart';

// ---------------------------------------------------------------------------
// Screen 14: On Hold   (Figma: "iPhone 14 & 15 Pro - 14")
// ---------------------------------------------------------------------------
class OnHoldScreen extends StatelessWidget {
  const OnHoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneCanvas(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Color(0xFFFFF5F6), Color(0xFFFDEEF0)],
        stops: [0, 0.55, 1],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          art('On Hold/001_L_BG_Circle.png', 140, 120, 253, 600),
          art('On Hold/002_L_OB_Illustration.png', 16, 226, 372, 346),
          ...screenHeader(
              context, const [Seg('On '), Seg('Hold', red: true)],
              'MONI lost its position.'),
          Positioned(
            left: 29,
            top: 598,
            child: PrimaryButton(
              label: 'Carry On',
              onTap: () => goHome(context),
            ),
          ),
          Positioned(
            left: 29,
            top: 668,
            child: SecondaryButton(
              label: 'Drive It Myself',
              icon: Icons.sports_esports_outlined,
              onTap: () => goTab(context, 1),
            ),
          ),
          bottomNavBar(context, 0),
        ],
      ),
    );
  }
}
