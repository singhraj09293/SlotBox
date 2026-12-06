import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppText {
  static final TextStyle headlineLg = GoogleFonts.redHatText(
      fontSize: 28, fontWeight: FontWeight.w700, height: 34 / 28, letterSpacing: -0.25);
  static final TextStyle headlineMd = GoogleFonts.redHatText(
      fontSize: 22, fontWeight: FontWeight.w700, height: 28 / 22);
  static final TextStyle titleLg = GoogleFonts.redHatText(
      fontSize: 18, fontWeight: FontWeight.w600, height: 24 / 18);
  static final TextStyle titleMd = GoogleFonts.redHatText(
      fontSize: 16, fontWeight: FontWeight.w600, height: 22 / 16, letterSpacing: 0.1);
  static final TextStyle bodyMd = GoogleFonts.instrumentSans(
      fontSize: 14, fontWeight: FontWeight.w400, height: 20 / 14, letterSpacing: 0.2);
  static final TextStyle bodySm = GoogleFonts.instrumentSans(
      fontSize: 12, fontWeight: FontWeight.w400, height: 16 / 12, letterSpacing: 0.25);
  static final TextStyle labelLg = GoogleFonts.instrumentSans(
      fontSize: 14, fontWeight: FontWeight.w600, height: 20 / 14, letterSpacing: 0.1);
  static final TextStyle monoMd = GoogleFonts.sourceCodePro(
      fontSize: 13, fontWeight: FontWeight.w600, height: 18 / 13, letterSpacing: 0.2);
}