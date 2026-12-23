import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/contol/cubits/drive_command.dart';

class DrivePad extends StatelessWidget {
  final Widget child;
  final ValueChanged<DriveCommand>? onLift;

  const DrivePad({super.key, required this.child, this.onLift});

  DriveCommand? _keyAt(BuildContext context, Offset position) {
    final result = HitTestResult();
    WidgetsBinding.instance
        .hitTestInView(result, position, View.of(context).viewId);
    for (final entry in result.path) {
      final target = entry.target;
      if (target is RenderMetaData && target.metaData is DriveCommand) {
        return target.metaData as DriveCommand;
      }
    }
    return null;
  }

  void _track(BuildContext context, Offset position) {
    final cubit = context.read<ControlCubit>();
    final key = _keyAt(context, position);
    if (key == null || key == cubit.state.held) return;
    HapticFeedback.selectionClick();
    cubit.hold(key);
  }

  void _lift(BuildContext context) {
    final cubit = context.read<ControlCubit>();
    final last = cubit.state.held;
    cubit.release();
    if (last != null) onLift?.call(last);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (e) => _track(context, e.position),
      onPointerMove: (e) {
        if (context.read<ControlCubit>().state.held != null) {
          _track(context, e.position);
        }
      },
      onPointerUp: (_) => _lift(context),
      onPointerCancel: (_) => context.read<ControlCubit>().release(),
      child: child,
    );
  }
}
