import 'package:flutter/material.dart';

/// All the colours of the MONI app, read from the Figma file.
class AppColors {
  AppColors._();

  // -------------------------------------------------------------------------
  // Reds
  // -------------------------------------------------------------------------
  static const red = Color(0xFFC8101E); // onboarding button, active dot
  static const redBright = Color(0xFFE3101E); // primary button start, accents
  static const redText = Color(0xFFB8131B); // red words in titles
  static const redDeep = Color(0xFFA30D17); // primary button end
  static const redGlow = Color(0xFFEE2A34); // STOP pill / progress bar start
  static const redDark = Color(0xFFB30D17); // STOP pill end
  static const alertRed = Color(0xFFF0282F); // "Not Responding" red
  static const redTint = Color(0xFFFFF1F2); // active digit in the ID box
  static const successRed = Color(0xFFD90000);
  static const connectRed = Color(0xFFE3141B);
  static const idBubble = Color(0xFFFFEDEC);
  static const idBubbleBorder = Color(0xFFFD4B50);

  // -------------------------------------------------------------------------
  // Text and icons
  // -------------------------------------------------------------------------
  static const ink = Color(0xFF111111); // titles
  static const body = Color(0xFF3A3A3C); // subtitles
  static const muted = Color(0xFF5A5A5E); // secondary text
  static const step = Color(0xFF8E8E93); // "02", "03" ... and small grey icons
  static const iconGrey = Color(0xFF3A3A3C); // small status icons
  static const hint = Color(0xFFA1A1A6); // hints, disabled button text
  static const placeholder = Color(0xFF9A9AA0); // empty digit underline
  static const lightText = Color(0xFFE9E9EC); // body text on dark screens
  static const darkText = Color(0xFF2C2C2E);
  static const successText = Color(0xFF1E1E1E);

  // -------------------------------------------------------------------------
  // Surfaces and lines
  // -------------------------------------------------------------------------
  static const white = Colors.white;
  static const canvas = Color(0xFFF5F5F6); // around the 393 x 852 design
  static const darkCanvas = Color(0xFF1B1B1D); // dark screens
  static const line = Color(0xFFECECEF); // card borders and dividers
  static const cardBorder = Color(0xFFEFEFF2);
  static const lightGrey =
      Color(0xFFE5E5EA); // field border, disabled, toggle off
  static const track = Color(0xFFE9E9EC); // progress bar track
  static const outline = Color(0xFFC7C7CC); // ID box border, unchecked radio
  static const dotOff = Color(0xFFD1D1D6); // inactive dots
  static const online = Color(0xFF34C759); // green "online" dot and battery

  // -------------------------------------------------------------------------
  // Shadows
  // -------------------------------------------------------------------------
  static const redShadow = Color(0x4DE3202B);
  static const buttonShadow = Color(0x4DC8101E);
  static const softShadow = Color(0x0F000000);
  static const cardShadow = Color(0x0D000000);

  // -------------------------------------------------------------------------
  // Gradients
  // -------------------------------------------------------------------------
  /// Red primary button (Connect, Continue, Join, Move ...).
  static const primaryGradient = LinearGradient(colors: [redBright, redDeep]);

  /// STOP pills, progress bar.
  static const stopGradient = LinearGradient(colors: [redGlow, redDark]);

  static const successGlow = RadialGradient(
    center: Alignment(-1, -0.8),
    radius: 0.9,
    colors: [Color(0x33E3141B), Color(0x00E3141B)],
  );

  /// Plain light screen background used by most robot screens.
  static const lightScreen = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.white, Color(0xFFFAFAFB), Color(0xFFF3F3F5)],
    stops: [0, 0.5, 1],
  );
}
