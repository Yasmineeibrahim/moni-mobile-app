import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';
import 'package:moni_app/contol/screens/drive_screen.dart';
import 'package:moni_app/contol/screens/eyes_screen.dart';
import 'package:moni_app/contol/screens/nearby_screen.dart';
import 'package:moni_app/contol/screens/nudge_screen.dart';
import 'package:moni_app/home/screens/home_screen.dart';
import 'package:moni_app/home/screens/on_hold_screen.dart';
import 'package:moni_app/scanning/screens/capture_screen.dart';

// ===========================================================================
// Design size and text
// ===========================================================================

// Every Figma phone screen is 393 x 852 (iPhone 14/15 Pro).
const double kW = 393;
const double kH = 852;

/// Inter text style. [line] is the Figma line height in px, [ls] is the Figma
/// letter spacing as a fraction (-0.025 means -2.5%).
TextStyle inter(double size, FontWeight weight, Color color,
    {double? line, double ls = 0}) {
  return GoogleFonts.inter(
    fontSize: size,
    fontWeight: weight,
    color: color,
    letterSpacing: ls * size,
    height: line == null ? null : line / size,
  ).copyWith(leadingDistribution: TextLeadingDistribution.even);
}

/// Recreates a CSS linear-gradient(angle, ...) on a 393 x 852 box.
LinearGradient cssGradient(double deg, List<Color> colors, List<double> stops) {
  final a = deg * math.pi / 180;
  final dx = math.sin(a);
  final dy = -math.cos(a);
  final len = (kW * dx).abs() + (kH * dy).abs();
  return LinearGradient(
    begin: Alignment(-dx * len / kW, -dy * len / kH),
    end: Alignment(dx * len / kW, dy * len / kH),
    colors: colors,
    stops: stops,
  );
}

/// A piece of title text; [red] pieces use the red title colour.
class Seg {
  final String text;
  final bool red;
  const Seg(this.text, {this.red = false});
}

/// Builds a multi-line title where some words are red.
TextSpan richLines(List<List<Seg>> lines, TextStyle base,
    {Color red = AppColors.redText}) {
  final spans = <InlineSpan>[];
  for (var i = 0; i < lines.length; i++) {
    for (final s in lines[i]) {
      spans.add(TextSpan(
        text: s.text,
        style: s.red ? TextStyle(color: red) : null,
      ));
    }
    if (i < lines.length - 1) spans.add(const TextSpan(text: '\n'));
  }
  return TextSpan(style: base, children: spans);
}

// ===========================================================================
// Images
// ===========================================================================

/// An exported Figma layer, placed at its exact Figma position and size.
Widget art(String file, double l, double t, double w, double h) {
  return Positioned(
    left: l,
    top: t,
    width: w,
    height: h,
    child: Image.asset(
      'lib/assets/images/$file',
      fit: BoxFit.fill,
      filterQuality: FilterQuality.high,
      // If a file is missing or broken, show nothing and name it in the terminal.
      errorBuilder: (context, error, stack) {
        debugPrint('PROBLEM WITH IMAGE: lib/assets/images/$file');
        return const SizedBox.shrink();
      },
    ),
  );
}

/// An image placed by width only; the height follows the picture.
Widget artW(String file, double l, double t, double w) {
  return Positioned(
    left: l,
    top: t,
    width: w,
    child: Image.asset(
      'lib/assets/images/$file',
      width: w,
      fit: BoxFit.fitWidth,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stack) {
        debugPrint('PROBLEM WITH IMAGE: lib/assets/images/$file');
        return const SizedBox.shrink();
      },
    ),
  );
}

// ===========================================================================
// Navigation
// ===========================================================================

/// Fade between screens.
Route<T> fadeRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    pageBuilder: (_, _, _) => page,
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
    transitionDuration: const Duration(milliseconds: 300),
  );
}

void replaceAll(BuildContext context, Widget page) =>
    Navigator.of(context).pushAndRemoveUntil(fadeRoute(page), (route) => false);

void openOnHold(BuildContext context) =>
    Navigator.of(context).push(fadeRoute(const OnHoldScreen()));

void goHome(BuildContext context) => replaceAll(context, const HomeScreen());

/// Bottom tab bar targets: 0 Home, 1 Drive, 2 Map/Capture, 3 Layers, 4 Settings.
void goTab(BuildContext context, int i) {
  switch (i) {
    case 0:
      goHome(context);
    case 1:
      replaceAll(context, const DriveScreen());
    case 2:
      replaceAll(context, const CaptureScreen());
    default:
      debugPrint('Tab $i pressed (screen not built yet)');
  }
}

// ===========================================================================
// Bottom nav bar (Figma: x 29, y 744, 338 x 74)
// ===========================================================================
Widget bottomNavBar(BuildContext context, int active) {
  const icons = [
    Icons.home_rounded,
    Icons.sports_esports_outlined,
    Icons.map_outlined,
    Icons.layers_outlined,
    Icons.settings_outlined,
  ];
  Widget tab(int i) {
    final on = i == active;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        final onTabRoot = ModalRoute.of(context)?.isFirst ?? true;
        if (!on || !onTabRoot) goTab(context, i);
      },
      child: SizedBox(
        width: 34,
        height: 54,
        child: Column(
          children: [
            const SizedBox(height: 13),
            Icon(icons[i],
                size: 28, color: on ? AppColors.redBright : AppColors.step),
            const SizedBox(height: 9),
            Container(
              width: 34,
              height: 4,
              decoration: BoxDecoration(
                color: on ? AppColors.redBright : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  return Positioned(
    left: 29,
    top: 744,
    width: 338,
    height: 74,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 26),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.cardBorder),
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
              color: Color(0x12000000), blurRadius: 30, offset: Offset(0, 10)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [for (var i = 0; i < 5; i++) tab(i)],
      ),
    ),
  );
}

// ===========================================================================
// Phone canvas
// ===========================================================================

/// The exact 393 x 852 design, scaled to fit any phone or browser window.
class PhoneCanvas extends StatelessWidget {
  final Widget child;
  final Gradient? gradient;
  final Color background;

  /// true for dark screens: the phone's clock and battery turn white.
  final bool lightStatusBar;

  /// The portrait design size. Landscape screens use it turned sideways.
  final Size designSize;
  final Widget? backdrop;

  /// Used instead of [backdrop] when the screen is wider than it is tall.
  final Widget? landscapeBackdrop;

  /// Design y (portrait, landscape) that must stay above the keyboard; the
  /// whole design slides up just enough while the keyboard is open.
  final ({double portrait, double landscape})? keepAboveKeyboard;

  const PhoneCanvas({
    super.key,
    required this.child,
    this.gradient,
    this.background = AppColors.canvas,
    this.lightStatusBar = false,
    this.designSize = const Size(kW, kH),
    this.backdrop,
    this.landscapeBackdrop,
    this.keepAboveKeyboard,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            lightStatusBar ? Brightness.light : Brightness.dark,
        statusBarBrightness:
            lightStatusBar ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: background,
        resizeToAvoidBottomInset: false,
        // The background gradient fills the whole screen, so there are never
        // empty bands around the design.
        body: DecoratedBox(
          decoration: BoxDecoration(gradient: gradient),
          child: LayoutBuilder(
            builder: (context, screen) {
              // Wider than tall: use the landscape layout, kept clear of the
              // status bar and the camera cut-out.
              final landscape = screen.maxWidth > screen.maxHeight;
              final design = landscape ? designSize.flipped : designSize;
              final canvas = LayoutBuilder(
                builder: (context, box) {
                  final sx = box.maxWidth / design.width;
                  final sy = box.maxHeight / design.height;
                  final contain = math.min(sx, sy);
                  final cover = math.max(sx, sy);
                  // Phones are only a little taller or wider than the design:
                  // fill the screen and trim a few pixels at the edges. Very
                  // different shapes (tablet, desktop browser) show the whole
                  // design in the middle instead.
                  final scale = cover / contain <= 1.12 ? cover : contain;
                  final lift = _keyboardLift(context, box, design, scale,
                      landscape: landscape);
                  return ClipRect(
                    child: OverflowBox(
                      minWidth: design.width,
                      maxWidth: design.width,
                      minHeight: design.height,
                      maxHeight: design.height,
                      child: Transform.translate(
                        offset: Offset(0, -lift),
                        child: Transform.scale(
                          scale: scale,
                          child: SizedBox(
                            width: design.width,
                            height: design.height,
                            child: CanvasLayout(
                              landscape: landscape,
                              portraitSize: designSize,
                              child: child,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
              return Stack(
                fit: StackFit.expand,
                children: [
                  ?(landscape ? landscapeBackdrop ?? backdrop : backdrop),
                  landscape
                      ? SafeArea(bottom: false, child: canvas)
                      : canvas,
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  double _keyboardLift(
      BuildContext context, BoxConstraints box, Size design, double scale,
      {required bool landscape}) {
    final anchor = keepAboveKeyboard;
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    if (anchor == null || keyboard <= 0) return 0;
    final y = landscape ? anchor.landscape : anchor.portrait;
    final onScreen = box.maxHeight / 2 + (y - design.height / 2) * scale;
    return math.max(0, onScreen - (box.maxHeight - keyboard - 16));
  }
}

// ===========================================================================
// Onboarding title block (Figma "OB · Copy", screens 2 to 6)
// ===========================================================================
Widget onboardingCopy(String step, List<List<Seg>> titleLines, String body) {
  return Positioned(
    left: 28,
    top: 118,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(step, style: inter(16, FontWeight.w500, AppColors.step, ls: 0.02)),
        const SizedBox(height: 12),
        Text.rich(
          richLines(titleLines,
              inter(38, FontWeight.w700, AppColors.ink, line: 42, ls: -0.025)),
          softWrap: false,
        ),
        const SizedBox(height: 16),
        Text(body,
            softWrap: false,
            style: inter(20, FontWeight.w400, AppColors.body,
                line: 26, ls: -0.01)),
      ],
    ),
  );
}

// ===========================================================================
// Robot status row, STOP pill, screen header, mode switch
// ===========================================================================

/// The three little robot icons (Wi-Fi, signal, battery) at the top left.
Widget robotStatus({
  double left = 31,
  double top = 72,
  double gap = 18,
  double wifiSize = 24,
  double signalSize = 24,
  double batterySize = 28,
  bool wifiOff = false,
  bool alertDot = false,
  bool onlineDot = false,
  bool greenBattery = false,
  bool signalBars = false,
}) {
  final dot = alertDot || onlineDot;
  return Positioned(
    left: left,
    top: top,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(wifiOff ? Icons.wifi_off : Icons.wifi,
            size: wifiSize,
            color: wifiOff ? AppColors.redBright : AppColors.iconGrey),
        SizedBox(width: gap),
        SizedBox(
          width: signalSize,
          height: signalSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(signalBars ? Icons.signal_cellular_alt : Icons.sensors,
                  size: signalSize, color: AppColors.iconGrey),
              if (dot)
                Positioned(
                  left: 18.5,
                  top: 0,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                        color:
                            onlineDot ? AppColors.online : AppColors.redBright,
                        shape: BoxShape.circle),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(width: gap),
        Icon(Icons.battery_full,
            size: batterySize,
            color: greenBattery ? AppColors.online : AppColors.iconGrey),
      ],
    ),
  );
}

/// The small red STOP pill (96 x 36).
Widget stopPillSmall({double top = 61, VoidCallback? onTap}) {
  return Positioned(
    left: 271,
    top: top,
    child: GestureDetector(
      onTap: onTap ?? () => debugPrint('STOP pressed'),
      child: Container(
        width: 96,
        height: 36,
        decoration: BoxDecoration(
          gradient: AppColors.stopGradient,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
                color: AppColors.redShadow,
                blurRadius: 14,
                offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(width: 8),
            Text('STOP',
                style: inter(14, FontWeight.w700, AppColors.white, ls: 0.06)),
          ],
        ),
      ),
    ),
  );
}

/// Status icons, STOP pill, big title and subtitle shared by screens 14-21.
List<Widget> screenHeader(
    BuildContext context, List<Seg> title, String subtitle,
    {bool stop = true}) {
  return [
    robotStatus(onlineDot: true, greenBattery: true),
    if (stop) stopPillSmall(top: 68, onTap: () => openOnHold(context)),
    Positioned(
      left: 29,
      top: 124,
      child: Text.rich(
        richLines([title],
            inter(52, FontWeight.w700, AppColors.ink, line: 62, ls: -0.03)),
        softWrap: false,
      ),
    ),
    Positioned(
      left: 30,
      top: 188,
      child: Text(subtitle,
          softWrap: false,
          style:
              inter(20, FontWeight.w400, AppColors.muted, line: 28, ls: -0.01)),
    ),
  ];
}

/// The small pill with four mode icons (Drive / Nudge / ...), 108 x 32.
Widget modeSwitch(BuildContext context, int active,
    {required double left, required double top}) {
  const icons = [
    Icons.sports_esports_outlined,
    Icons.open_with,
    Icons.fullscreen,
    Icons.document_scanner_outlined,
  ];
  Widget item(int i) {
    final on = i == active;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (on) return;
        if (i == 0) {
          replaceAll(context, const DriveScreen());
        } else if (i == 1) {
          replaceAll(context, const NudgeScreen());
        } else if (i == 2) {
          replaceAll(context, const EyesScreen());
        } else {
          replaceAll(context, const NearbyScreen());
        }
      },
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: on ? AppColors.redBright : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(icons[i],
            size: 16, color: on ? AppColors.white : AppColors.step),
      ),
    );
  }

  return Positioned(
    left: left,
    top: top,
    width: 108,
    height: 32,
    child: Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: AppColors.softShadow,
              blurRadius: 12,
              offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [for (var i = 0; i < 4; i++) item(i)],
      ),
    ),
  );
}

// ===========================================================================
// Buttons
// ===========================================================================

/// Figma "Connect / Primary Button": 338 x 56. Pass onTap: null for the
/// Disabled state.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool arrow;
  final IconData? leading;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.arrow = true,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final fg = enabled ? AppColors.white : AppColors.hint;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338,
        height: 56,
        decoration: BoxDecoration(
          gradient: enabled ? AppColors.primaryGradient : null,
          color: enabled ? null : AppColors.lightGrey,
          borderRadius: BorderRadius.circular(28),
          boxShadow: enabled
              ? const [
                  BoxShadow(
                    color: AppColors.buttonShadow,
                    blurRadius: 10,
                    offset: Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leading != null) ...[
              Icon(leading, size: 20, color: fg),
              const SizedBox(width: 8),
            ],
            Text(label, style: inter(17, FontWeight.w600, fg, ls: -0.01)),
            if (arrow) ...[
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward, size: 20, color: fg),
            ],
          ],
        ),
      ),
    );
  }
}

/// White 338 x 56 button with a red icon (e.g. "Drive It Myself").
class SecondaryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  const SecondaryButton(
      {super.key, required this.label, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
                color: AppColors.softShadow,
                blurRadius: 20,
                offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 26, color: AppColors.redBright),
            const SizedBox(width: 10),
            Text(label,
                style: inter(17, FontWeight.w600, AppColors.ink, ls: -0.01)),
          ],
        ),
      ),
    );
  }
}

/// Red 338 x 56 button with an icon on the left and one on the right.
class WideActionButton extends StatelessWidget {
  final String label;
  final IconData leading;
  final IconData trailing;
  final VoidCallback? onTap;
  const WideActionButton({
    super.key,
    required this.label,
    required this.leading,
    this.trailing = Icons.chevron_right,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338,
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 22),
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
        child: Row(
          children: [
            Icon(leading, size: 24, color: AppColors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style:
                      inter(17, FontWeight.w600, AppColors.white, ls: -0.01)),
            ),
            Icon(trailing, size: 24, color: AppColors.white),
          ],
        ),
      ),
    );
  }
}

/// White 338 x 56 option row with a red icon and a chevron.
class OptionRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  const OptionRow(
      {super.key, required this.label, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338,
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
                color: AppColors.softShadow,
                blurRadius: 20,
                offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: AppColors.redBright),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: inter(17, FontWeight.w600, AppColors.ink, ls: -0.01)),
            ),
            const Icon(Icons.chevron_right, size: 24, color: AppColors.step),
          ],
        ),
      ),
    );
  }
}

/// A drive-pad key that shrinks slightly while pressed.
class PadButton extends StatefulWidget {
  final double width;
  final double height;
  final Widget child;
  final bool red;
  final double radius;
  final VoidCallback? onTap;
  const PadButton({
    super.key,
    required this.width,
    required this.height,
    required this.child,
    this.red = false,
    this.radius = 26,
    this.onTap,
  });

  @override
  State<PadButton> createState() => _PadButtonState();
}

class _PadButtonState extends State<PadButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 0.95 : 1,
        duration: const Duration(milliseconds: 90),
        child: Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: widget.red
                  ? const [AppColors.redGlow, AppColors.redDark]
                  : const [AppColors.white, Color(0xFFF1F1F3)],
            ),
            border: widget.red ? null : Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(widget.radius),
            boxShadow: [
              BoxShadow(
                color:
                    widget.red ? AppColors.redShadow : const Color(0x12000000),
                blurRadius: widget.red ? 18 : 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: widget.child,
        ),
      ),
    );
  }
}

/// On/off switch (54 x 32).
class AppToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const AppToggle({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 54,
        height: 32,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: value ? AppColors.redBright : AppColors.lightGrey,
          borderRadius: BorderRadius.circular(16),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 4,
                    offset: Offset(0, 2)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
