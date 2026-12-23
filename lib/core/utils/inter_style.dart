import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle interStyle(double size, FontWeight weight, Color color,
    {double? line, double ls = 0}) {
  return GoogleFonts.inter(
    fontSize: size,
    fontWeight: weight,
    color: color,
    letterSpacing: ls * size,
    height: line == null ? null : line / size,
  ).copyWith(leadingDistribution: TextLeadingDistribution.even);
}
