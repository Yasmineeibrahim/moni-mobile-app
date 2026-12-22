import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/robot_id_tag_state.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/painters/tag_painter.dart';

class RobotIdTag extends StatefulWidget {
  const RobotIdTag({super.key, this.id = 'XXXX'});

  final String id;

  @override
  State<RobotIdTag> createState() => _RobotIdTagState();
}

class _RobotIdTagState extends State<RobotIdTag> with TickerProviderStateMixin {
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  );
  late final Listenable _ticks = Listenable.merge([_intro, _loop]);

  @override
  void initState() {
    super.initState();
    _intro.addStatusListener(_onIntroStatus);
    _intro.forward();
  }

  void _onIntroStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) _loop.repeat();
  }

  @override
  void dispose() {
    _intro.dispose();
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = inter(20, FontWeight.w600, Colors.black);
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _ticks,
        builder: (context, _) {
          final state = RobotIdTagState(
            intro: _intro.value,
            loop: _loop.value,
            looping: _intro.isCompleted,
          );
          final flash = state.flash;
          return SizedBox(
            width: 360,
            height: 170,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                CustomPaint(
                  size: const Size(360, 170),
                  painter: TagPainter(
                    beam: state.beam,
                    labelGlow: state.labelGlow,
                    scan: state.scan,
                    pulse: state.pulse,
                  ),
                ),
                Positioned.fromRect(
                  rect: const Rect.fromLTWH(123, 22, 215, 58),
                  child: Opacity(
                    opacity: state.bubbleOpacity,
                    child: Transform.scale(
                      scale: state.bubbleScale,
                      alignment: Alignment.bottomLeft,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.idBubble,
                          border: Border.all(
                              color: AppColors.idBubbleBorder, width: 2),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.connectRed
                                  .withValues(alpha: 0.4 + 0.3 * flash),
                              blurRadius: 14 + 8 * flash,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Robot ID: #', style: style),
                            for (var i = 0; i < widget.id.length; i++)
                              SizedBox(
                                width: 14,
                                child: Center(
                                  child: Text(
                                    state.idChar(widget.id, i),
                                    style: style,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
