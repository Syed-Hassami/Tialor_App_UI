import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Appcolors {
  static final ColorScheme lightcolorstheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFFE0F7EF),
    onPrimary: Color(0xFFE0F7EF),
    onPrimaryContainer: Color(0xffF6F6F6), //this is the signup container color
    secondary: Color(0xFF190152),
    onSecondary: Color(0xffFFFFFF),
    error: Color(0xff34A853),
    onError: Color(0xffFFFFFF),
    surface: Color(0xff000000), //this is the text color
    onSurface: Color(0xff4285F4), //this is for the forget Password button
  );
}

class TextStyles {
  TextStyle bold = GoogleFonts.titilliumWeb(
    fontWeight: FontWeight.bold,
    fontSize: 10.sp,
  );
}
