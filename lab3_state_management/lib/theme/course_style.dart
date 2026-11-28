import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CourseStyle {
  static const orange = Color(0xFFFF7401);
  static const textDark = Color(0xFF1F1F2E);
  static const textGrey = Color(0xFF9E9EA9);
  static const textLight = Color(0xFFC5C5CE);

  static TextStyle text(double size, FontWeight w, Color c,
      {double height = 1.2}) =>
      GoogleFonts.roboto(
          fontSize: size, fontWeight: w, color: c, height: height);
}