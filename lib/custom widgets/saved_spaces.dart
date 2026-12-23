import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/pill_button.dart';

class SavedSpaces extends StatelessWidget {
  final List<(String, IconData)> rooms;
  final int selected;
  final bool visible;
  final ValueChanged<int> onPick;

  const SavedSpaces({
    super.key,
    required this.rooms,
    required this.selected,
    required this.visible,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      top: 300,
      width: 393,
      height: 80,
      child: IgnorePointer(
        ignoring: !visible,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: const Duration(milliseconds: 250),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text('Saved spaces',
                    style: interStyle(19, FontWeight.w700, AppColors.ink,
                        line: 24, ls: -0.01)),
              ),
              const SizedBox(height: 9),
              SizedBox(
                height: 46,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  itemCount: rooms.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 11),
                  itemBuilder: (context, i) => Align(
                    alignment: Alignment.topCenter,
                    child: PillButton(
                      label: rooms[i].$1,
                      icon: rooms[i].$2,
                      style: i == selected ? PillStyle.tint : PillStyle.white,
                      width: null,
                      height: 38,
                      fontSize: 16,
                      weight: FontWeight.w500,
                      pad: 14,
                      onTap: () => onPick(i),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
