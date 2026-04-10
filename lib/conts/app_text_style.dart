import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle {
  //------------------------------------//
  // Playfair Font Start
  //------------------------------------//

  // White Color Start
  static final titleWhite20w700 = GoogleFonts.playfairDisplay(
    fontSize: 20,
    color: Colors.white,
    fontWeight: FontWeight(700),
  );
  static final titleWhite16w700 = GoogleFonts.playfairDisplay(
      fontSize: 16,
      color: Colors.white,
      fontWeight: FontWeight(700),
  );
  static final titleWhite16w500 = GoogleFonts.playfairDisplay(
      fontSize: 16,
      color: Colors.white,
      fontWeight: FontWeight(500),
  );

  static final titleWhite14w500 = GoogleFonts.playfairDisplay(
      fontSize: 14,
      color: Colors.white,
      fontWeight: FontWeight(500)
  );

  static final titleWhite12w500 = GoogleFonts.playfairDisplay(
      fontSize: 12,
      color: Colors.white,
      fontWeight: FontWeight(500)
  );

  static final titleWhite10w500 = GoogleFonts.playfairDisplay(
    fontSize: 10,
    color: Color(0xFFF5F5F5).withValues(alpha: 0.90),
    fontWeight: FontWeight(500),
  );

  static final titleWhite10w400 = GoogleFonts.playfairDisplay(
      fontSize: 10,
      color: Colors.white,
      fontWeight: FontWeight(400),
  );
  // End Here

  static final titleGray100w400 = GoogleFonts.playfairDisplay(
    fontSize: 10,
    color: Color(0xFFF5F5F5).withValues(alpha: 0.90),
    fontWeight: FontWeight(400),
  );

  // Violet Color Start
  static final titleViolet12w600 = GoogleFonts.playfairDisplay(
    fontSize: 12,
    color: Color(0xFF764CA5),
    fontWeight: FontWeight(600),
  );

  static final titleViolet12w500 = GoogleFonts.playfairDisplay(
    fontSize: 12,
    color: Color(0xFF764CA5),
    fontWeight: FontWeight(500),
  );

  static final titleViolet10w500 = GoogleFonts.playfairDisplay(
    fontSize: 10,
    color: Color(0xFF764CA5),
    fontWeight: FontWeight(500),
  );
  // End Here

  // Black Color Start
  static final titleBlack16w700 = GoogleFonts.playfairDisplay(
    fontSize: 16,
    color: Colors.black,
    fontWeight: FontWeight(700),
  );

  static final titleBlack10w500 = GoogleFonts.playfairDisplay(
    fontSize: 10,
    color: Colors.black,
    fontWeight: FontWeight(500),
  );

  static final titleBlack16w400 = GoogleFonts.playfairDisplay(
    fontSize: 16,
    color: Colors.black,
    fontWeight: FontWeight(400),
  );
  // End Here

  //------------------------------------//
  // DM Sans Font Start
  //------------------------------------//

  // White Color Start
  static final textWhite20w700 = GoogleFonts.dmSans(
    fontSize: 20,
    color: Colors.white,
    fontWeight: FontWeight(700),
  );
  static final textWhite14w500 = GoogleFonts.dmSans(
    fontSize: 14,
    color: Colors.white,
    fontWeight: FontWeight(500),
  );
  // End Here

  // Violet Color Start
  static final textViolet14w700 = GoogleFonts.dmSans(
    fontSize: 14,
    color: Color(0xFF764CA5),
    fontWeight: FontWeight(700),
  );

  static final textViolet10w500 = GoogleFonts.dmSans(
    fontSize: 10,
    color: Color(0xFF764CA5).withValues(alpha: 0.86),
    fontWeight: FontWeight(500),
  );
  // End Here
}

