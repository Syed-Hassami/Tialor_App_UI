import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class SignUptextfield extends StatefulWidget {
  const SignUptextfield({super.key, required this.hinttext});
  final String hinttext;

  @override
  State<SignUptextfield> createState() => _SignUptextfieldState();
}

class _SignUptextfieldState extends State<SignUptextfield> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.r),
        boxShadow: [
          BoxShadow(
            color: Appcolors.lightcolorstheme.onPrimaryContainer,
            blurRadius: 2.r,
            offset: Offset(3, 0),
            spreadRadius: -2.r,
          ),
        ],
        border: Border(
          left: BorderSide(
            color: const Color.fromARGB(241, 211, 209, 209),
            width: 3.w,
          ),
          top: BorderSide(
            color: const Color.fromARGB(241, 211, 209, 209),
            width: 2.w,
          ),
        ),
      ),
      child: TextField(
        cursorColor: Appcolors.lightcolorstheme.surface,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
          border: InputBorder.none,
          hintText: widget.hinttext,
          hintStyle: GoogleFonts.outfit(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 125, 125, 125),
          ),
        ),
      ),
    );
  }
}
