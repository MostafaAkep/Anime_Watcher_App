import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyles {
  static final TextStyle _baseFont = GoogleFonts.raleway();

  static final TextStyle b24 = _baseFont.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle b16 = _baseFont.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle b15 = _baseFont.copyWith(
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle bw14 = _baseFont.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static final TextStyle bp14 = _baseFont.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: Colors.deepPurple,
  );

  static final TextStyle b12 = _baseFont.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );
}
