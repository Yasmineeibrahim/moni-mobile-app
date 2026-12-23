import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/custom widgets/scan_options_sheet.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/viewing/cubits/viewing_cubit.dart';

class Scans2dOptionsScreen extends StatelessWidget {
  const Scans2dOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ViewingCubit>();
    void close() => Navigator.of(context).pop();

    return ScreenFrame(
      background: Colors.transparent,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child:
                GestureDetector(behavior: HitTestBehavior.opaque, onTap: close),
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(10, 520, 378, 225),
            landscape: const Rect.fromLTWH(452, 150, 378, 225),
            children: [
              ScanOptionsSheet(onClose: close, onOption: cubit.option),
            ],
          ),
        ],
      ),
    );
  }
}
