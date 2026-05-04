import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class SlotsScreen extends StatefulWidget {
  const SlotsScreen({super.key});

  @override
  State<SlotsScreen> createState() => _SlotsScreenState();
}

class _SlotsScreenState extends State<SlotsScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.h,
      width: 60.w,
      decoration: BoxDecoration(
        color: Appcolors.lightcolorstheme.onError,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Appcolors.lightcolorstheme.onPrimaryContainer,
            blurRadius: 2.r,
            offset: Offset(3, 0),
            spreadRadius: -2,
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
      child: Center(
        child: Text(
          '2',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            fontSize: 17.sp,
          ),
        ),
      ),
    );
  }
}
