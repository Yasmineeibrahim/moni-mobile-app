import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class LiveTag extends StatefulWidget {
  final double left;
  final double top;

  const LiveTag({super.key, required this.left, required this.top});

  @override
  State<LiveTag> createState() => _LiveTagState();
}

class _LiveTagState extends State<LiveTag> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.left,
      top: widget.top,
      height: 22,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeTransition(
            opacity: Tween(begin: 0.25, end: 1.0)
                .animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
            child: Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: AppColors.redBright,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: AppColors.redBright.withValues(alpha: 0.5),
                      blurRadius: 6),
                ],
              ),
            ),
          ),
          const SizedBox(width: 7),
          Text('LIVE',
              style: interStyle(14, FontWeight.w700, AppColors.ink,
                  line: 22, ls: 0.04)),
        ],
      ),
    );
  }
}
