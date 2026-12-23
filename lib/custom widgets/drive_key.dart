import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/contol/cubits/drive_command.dart';

class DriveKey extends StatelessWidget {
  final DriveCommand command;
  final double width;
  final double height;
  final Widget child;
  final bool red;
  final double radius;

  const DriveKey({
    super.key,
    required this.command,
    required this.width,
    required this.height,
    required this.child,
    this.red = false,
    this.radius = 26,
  });

  @override
  Widget build(BuildContext context) {
    final down = context.select((ControlCubit c) => c.state.held == command);
    final lit = red || down;
    return MetaData(
      metaData: command,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: down ? 0.94 : 1,
        duration: const Duration(milliseconds: 90),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: red && down
                  ? const [AppColors.redDark, Color(0xFF8E0A12)]
                  : lit
                      ? const [AppColors.redGlow, AppColors.redDark]
                      : const [AppColors.white, Color(0xFFF1F1F3)],
            ),
            border:
                Border.all(color: lit ? Colors.transparent : AppColors.line),
            borderRadius: BorderRadius.circular(radius),
            boxShadow: [
              BoxShadow(
                color: lit ? AppColors.redShadow : const Color(0x12000000),
                blurRadius: lit ? 18 : 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: IconTheme(
            data: IconThemeData(color: lit ? AppColors.white : AppColors.ink),
            child: child,
          ),
        ),
      ),
    );
  }
}
