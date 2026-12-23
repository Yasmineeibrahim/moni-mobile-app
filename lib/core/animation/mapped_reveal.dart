import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/core/models/piece_image.dart';
import 'package:moni_app/custom widgets/image_piece.dart';

class MappedReveal extends StatefulWidget {
  const MappedReveal({super.key});

  @override
  State<MappedReveal> createState() => _MappedRevealState();
}

class _MappedRevealState extends State<MappedReveal>
    with TickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..forward();

  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 5000),
  )..repeat();

  static const _dir = 'lib/assets/images/Mapped';
  static const _card =
      PieceImage('013_I_Floor_plan_card_clean.png', 23, 336, 214, 156);
  static const _room = PieceImage('014_I_3D_room.png', 159, 272, 210, 194);
  static const _badge = PieceImage('015_I_Done_badge.png', 151, 388, 68, 70);

  static const _cardIn = Interval(0.0, 0.45, curve: Curves.easeOutCubic);
  static const _roomIn = Interval(0.15, 0.6, curve: Curves.easeOutCubic);
  static const _badgeIn = Interval(0.5, 0.9, curve: Curves.elasticOut);

  @override
  void dispose() {
    _c.dispose();
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: Listenable.merge([_c, _float]),
        builder: (context, _) {
          final card = _cardIn.transform(_c.value);
          final room = _roomIn.transform(_c.value);
          final badge = _badgeIn.transform(_c.value);
          final a = 2 * math.pi * _float.value;
          final cardBob = Offset(0, -5 * math.sin(a)) * card;
          final roomBob = Offset(0, -6 * math.sin(a + 2.2)) * room;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              ImagePiece(
                k: 1,
                dir: _dir,
                _card,
                _card.center + Offset(-48, 16) * (1 - card) + cardBob,
                1,
                card,
              ),
              ImagePiece(
                k: 1,
                dir: _dir,
                _room,
                _room.center + Offset(48, -16) * (1 - room) + roomBob,
                1,
                room,
              ),
              if (badge > 0)
                ImagePiece(
                  k: 1,
                  dir: _dir,
                  _badge,
                  _badge.center,
                  badge,
                  badge * 2,
                ),
            ],
          );
        },
      ),
    );
  }
}
