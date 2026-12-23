import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const red = Color(0xFFC8101E);
  static const redBright = Color(0xFFE3101E);
  static const redText = Color(0xFFB8131B);
  static const redDeep = Color(0xFFA30D17);
  static const redGlow = Color(0xFFEE2A34);
  static const redDark = Color(0xFFB30D17);
  static const alertRed = Color(0xFFF0282F);
  static const redTint = Color(0xFFFFF1F2);
  static const tintFill = Color(0xFFFDE6E8);
  static const tintLine = Color(0xFFF7B6BC);
  static const connectRed = Color(0xFFE3141B);
  static const idBubble = Color(0xFFFFEDEC);
  static const idBubbleBorder = Color(0xFFFD4B50);

  static const ink = Color(0xFF111111);
  static const body = Color(0xFF3A3A3C);
  static const muted = Color(0xFF5A5A5E);
  static const label = Color(0xFF6E6E73);
  static const step = Color(0xFF8E8E93);
  static const iconGrey = Color(0xFF3A3A3C);
  static const hint = Color(0xFFA1A1A6);
  static const placeholder = Color(0xFF9A9AA0);
  static const lightText = Color(0xFFE9E9EC);
  static const darkText = Color(0xFF2C2C2E);

  static const white = Colors.white;
  static const canvas = Color(0xFFF5F5F6);
  static const darkCanvas = Color(0xFF1B1B1D);
  static const line = Color(0xFFECECEF);
  static const divider = Color(0xFFDEDEE3);
  static const cardBorder = Color(0xFFEFEFF2);
  static const lightGrey = Color(0xFFE5E5EA);
  static const track = Color(0xFFE9E9EC);
  static const outline = Color(0xFFC7C7CC);
  static const dotOff = Color(0xFFD1D1D6);
  static const online = Color(0xFF34C759);

  static const redShadow = Color(0x4DE3202B);
  static const buttonShadow = Color(0x4DC8101E);
  static const softShadow = Color(0x0F000000);
  static const cardShadow = Color(0x0D000000);

  static const primaryGradient = LinearGradient(colors: [redBright, redDeep]);

  static const stopGradient = LinearGradient(colors: [redGlow, redDark]);

  static const lightScreen = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.white, Color(0xFFFAFAFB), Color(0xFFF3F3F5)],
    stops: [0, 0.5, 1],
  );
}
