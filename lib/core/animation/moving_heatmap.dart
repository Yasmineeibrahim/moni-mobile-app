import 'package:flutter/material.dart';

import 'package:moni_app/painters/heatmap_room_painter.dart';

/// The onboarding 3 heatmap: heat that wanders around the room in a seamless
/// loop, with the room's tile grid glowing softly on top.
///
/// Place it exactly over `Onboarding 3/002_L_OB_Illustration.png`.
class MovingHeatmap extends StatefulWidget {
  const MovingHeatmap({
    super.key,
    this.duration = const Duration(seconds: 12),
  });

  /// Time for the heat to go once around the room.
  final Duration duration;

  static const String gridMaskAsset =
      'lib/assets/images/Onboarding 3/007_L_OB_Grid_mask.png';

  @override
  State<MovingHeatmap> createState() => _MovingHeatmapState();
}

class _MovingHeatmapState extends State<MovingHeatmap>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..repeat();

  ImageStream? _stream;
  late final ImageStreamListener _listener = ImageStreamListener(_onMask);
  ImageInfo? _mask;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final stream = const AssetImage(MovingHeatmap.gridMaskAsset)
        .resolve(createLocalImageConfiguration(context));
    if (stream.key == _stream?.key) return;
    _stream?.removeListener(_listener);
    _stream = stream..addListener(_listener);
  }

  void _onMask(ImageInfo info, bool synchronousCall) {
    setState(() {
      _mask?.dispose();
      _mask = info;
    });
  }

  @override
  void didUpdateWidget(MovingHeatmap old) {
    super.didUpdateWidget(old);
    if (old.duration != widget.duration) {
      _c
        ..duration = widget.duration
        ..repeat();
    }
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    _mask?.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: HeatmapRoomPainter(t: _c, gridMask: _mask?.image),
      ),
    );
  }
}
