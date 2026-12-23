import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/title_part.dart';

TextSpan redTitle(List<List<TitlePart>> lines, TextStyle base,
    {Color red = AppColors.redText}) {
  final spans = <InlineSpan>[];
  for (var i = 0; i < lines.length; i++) {
    for (final s in lines[i]) {
      spans.add(TextSpan(
        text: s.text,
        style: s.red ? TextStyle(color: red) : null,
      ));
    }
    if (i < lines.length - 1) spans.add(const TextSpan(text: '\n'));
  }
  return TextSpan(style: base, children: spans);
}
