import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/painters/lidar_rim_painter.dart';

/// The Connected illustration: the red glow behind the LiDAR dome gently
/// grows and shrinks, and the dome's two rims glare. Fills the 393 x 852
/// design.
class LidarGlare extends StatefulWidget {
  const LidarGlare({super.key});

  static const List<String> maskAssets = [
    'lib/assets/images/Connected/011_p_Rim_top.png',
    'lib/assets/images/Connected/012_p_Rim_lower.png',
    'lib/assets/images/Connected/013_p_Rim_halo.png',
  ];

  @override
  State<LidarGlare> createState() => _LidarGlareState();
}

class _LidarGlareState extends State<LidarGlare>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  )..repeat();

  final List<ImageStream?> _streams = List.filled(3, null);
  final List<ImageStreamListener?> _listeners = List.filled(3, null);
  final List<ImageInfo?> _infos = List.filled(3, null);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final config = createLocalImageConfiguration(context);
    for (var i = 0; i < LidarGlare.maskAssets.length; i++) {
      final stream = AssetImage(LidarGlare.maskAssets[i]).resolve(config);
      if (stream.key == _streams[i]?.key) continue;
      final old = _listeners[i];
      if (old != null) _streams[i]?.removeListener(old);
      final listener = ImageStreamListener((info, _) {
        setState(() {
          _infos[i]?.dispose();
          _infos[i] = info;
        });
      });
      _listeners[i] = listener;
      _streams[i] = stream..addListener(listener);
    }
  }

  @override
  void dispose() {
    for (var i = 0; i < _streams.length; i++) {
      final listener = _listeners[i];
      if (listener != null) _streams[i]?.removeListener(listener);
      _infos[i]?.dispose();
    }
    _c.dispose();
    super.dispose();
  }

  LidarRimMasks? get _masks {
    final top = _infos[0]?.image;
    final lower = _infos[1]?.image;
    final halo = _infos[2]?.image;
    if (top == null || lower == null || halo == null) return null;
    return LidarRimMasks(top: top, lower: lower, halo: halo);
  }

  Widget _image(String file) => Image.asset(
        'lib/assets/images/Connected/$file',
        fit: BoxFit.fill,
        filterQuality: FilterQuality.high,
      );

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBuilder(
            animation: _c,
            builder: (context, child) {
              final breath = 0.5 - 0.5 * math.cos(_c.value * 2 * math.pi);
              return Opacity(
                opacity: 0.8 + 0.2 * breath,
                child: Transform.scale(
                  scale: 1 + 0.08 * breath,
                  alignment: const Alignment(0, -0.04),
                  child: child,
                ),
              );
            },
            child: _image('001_L_BG_Dome_glow.png'),
          ),
          _image('002_L_OB_Illustration.png'),
          CustomPaint(painter: LidarRimPainter(_c, _masks)),
        ],
      ),
    );
  }
}
