import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class IdInput extends StatelessWidget {
  final String id;
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSubmitted;

  const IdInput({
    super.key,
    required this.id,
    required this.controller,
    required this.focusNode,
    required this.onSubmitted,
  });

  static const _centers = [32.0, 93.0, 147.0, 201.0, 255.0];

  @override
  Widget build(BuildContext context) {
    final active = id.length < ConnectionCubit.idLength ? id.length : -1;
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xB3FFFFFF),
              border: Border.all(color: AppColors.outline, width: 1.5),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
        for (var i = 0; i < ConnectionCubit.idLength; i++)
          if (i == active)
            Positioned(
              left: _centers[i] - 32,
              top: 0,
              width: 64,
              height: 54,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.redTint,
                  border: Border.all(color: AppColors.red, width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Container(
                    width: 2,
                    height: 22,
                    decoration: BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(1)),
                  ),
                ),
              ),
            )
          else if (i < id.length)
            Positioned(
              left: _centers[i] - 20,
              top: 0,
              width: 40,
              height: 54,
              child: Center(
                child: Text(id[i],
                    style: interStyle(26, FontWeight.w700, AppColors.ink)),
              ),
            )
          else
            Positioned(
              left: _centers[i] - 13,
              top: 36,
              width: 26,
              height: 2,
              child: DecoratedBox(
                decoration: BoxDecoration(
                    color: AppColors.placeholder,
                    borderRadius: BorderRadius.circular(1)),
              ),
            ),
        Positioned.fill(
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(ConnectionCubit.idLength),
            ],
            enableInteractiveSelection: false,
            showCursor: false,
            cursorColor: Colors.transparent,
            style: const TextStyle(color: Colors.transparent),
            decoration: const InputDecoration(
              border: InputBorder.none,
              counterText: '',
            ),
            onSubmitted: (_) => onSubmitted(),
          ),
        ),
      ],
    );
  }
}
