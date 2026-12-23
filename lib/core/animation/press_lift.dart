import 'package:flutter/material.dart';

class PressLift extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double lift;

  const PressLift({
    super.key,
    required this.child,
    this.onTap,
    this.lift = 12,
  });

  @override
  State<PressLift> createState() => _PressLiftState();
}

class _PressLiftState extends State<PressLift> {
  bool _down = false;

  void _set(bool v) => setState(() => _down = v);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _set(true),
      onTapCancel: () => _set(false),
      onTapUp: (_) {
        _set(false);
        widget.onTap?.call();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _down ? -widget.lift : 0, 0),
        child: widget.child,
      ),
    );
  }
}
