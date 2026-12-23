import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class ValueField extends StatelessWidget {
  final String label;
  final String range;
  final String unit;
  final TextEditingController controller;
  final bool signed;
  final bool autofocus;
  final String? error;
  final TextInputAction action;
  final VoidCallback? onDone;

  const ValueField({
    super.key,
    required this.label,
    required this.range,
    required this.unit,
    required this.controller,
    this.signed = false,
    this.autofocus = false,
    this.error,
    this.action = TextInputAction.next,
    this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    final bad = error != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(label, style: interStyle(15, FontWeight.w600, AppColors.ink)),
            const Spacer(),
            Text(bad ? error! : range,
                style: interStyle(13, FontWeight.w500,
                    bad ? AppColors.redBright : AppColors.step)),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: bad ? AppColors.tintFill : const Color(0xFFF4F4F6),
            border: Border.all(
                color: bad ? AppColors.tintLine : const Color(0xFFE6E6EA)),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  autofocus: autofocus,
                  textInputAction: action,
                  onSubmitted: (_) => onDone?.call(),
                  cursorColor: AppColors.redBright,
                  keyboardType: TextInputType.numberWithOptions(
                      decimal: true, signed: signed),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                        RegExp(signed ? r'^-?\d*\.?\d*' : r'^\d*\.?\d*')),
                  ],
                  style:
                      interStyle(22, FontWeight.w700, AppColors.ink, ls: -0.02),
                  decoration: const InputDecoration.collapsed(hintText: ''),
                ),
              ),
              Text(unit,
                  style: interStyle(17, FontWeight.w600, AppColors.step)),
            ],
          ),
        ),
      ],
    );
  }
}
