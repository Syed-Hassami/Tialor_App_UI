import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class CommonButton extends StatefulWidget {
  const CommonButton({super.key, required this.ontap, required this.text});
  final VoidCallback ontap;
  final String text;

  @override
  State<CommonButton> createState() => _CommonButtonState();
}

class _CommonButtonState extends State<CommonButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55.h,
      width: 350.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: Appcolors.lightcolorstheme.secondary,
      ),
      child: InkWell(
        onTap: widget.ontap,
        child: Center(
          child: Text(
            widget.text,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
              color: Appcolors.lightcolorstheme.onSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
