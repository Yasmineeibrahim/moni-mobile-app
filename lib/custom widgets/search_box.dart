import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/white_card.dart';

class SearchBox extends StatelessWidget {
  final double left;
  final double top;
  final double width;
  final String hint;
  final ValueChanged<String> onChanged;
  final VoidCallback? onFilter;

  const SearchBox({
    super.key,
    this.left = 28,
    required this.top,
    this.width = 337,
    required this.hint,
    required this.onChanged,
    this.onFilter,
  });

  @override
  Widget build(BuildContext context) {
    final text = interStyle(17, FontWeight.w400, AppColors.ink, line: 21);
    return WhiteCard(
      left: left,
      top: top,
      width: width,
      height: 48,
      radius: 24,
      border: const Color(0xFFE4E4E9),
      padding: const EdgeInsets.only(left: 17, right: 18),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, size: 22, color: AppColors.label),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              style: text,
              cursorColor: AppColors.redBright,
              textInputAction: TextInputAction.search,
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration.collapsed(
                hintText: hint,
                hintStyle: text.copyWith(color: AppColors.label),
              ),
            ),
          ),
          Container(width: 1, height: 26, color: AppColors.divider),
          const SizedBox(width: 17),
          GestureDetector(
            onTap: onFilter,
            child:
                const Icon(Icons.tune_rounded, size: 22, color: AppColors.ink),
          ),
        ],
      ),
    );
  }
}
