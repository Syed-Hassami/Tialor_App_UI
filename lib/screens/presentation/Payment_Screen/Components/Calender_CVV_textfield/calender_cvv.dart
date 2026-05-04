import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class CalenderCvvTextfield extends StatefulWidget {
  const CalenderCvvTextfield({
    super.key,
    required this.text,
    required this.imagepath,
    required this.text2,
  });
  final String text;
  final String text2;
  final String imagepath;

  @override
  State<CalenderCvvTextfield> createState() => _CalenderCvvTextfieldState();
}

class _CalenderCvvTextfieldState extends State<CalenderCvvTextfield> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.text,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
                fontSize: 12.sp,
                color: Appcolors.lightcolorstheme.secondary,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Container(
          height: 50.h,
          width: 150.w,
          decoration: BoxDecoration(
            color: Appcolors.lightcolorstheme.onSecondary,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                blurRadius: 2,
                spreadRadius: 2,
                offset: Offset(1, 2),
                color: Colors.grey,
              ),
            ],
          ),
          child: Row(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 5),
                child: Image.asset(
                  widget.imagepath,
                  width: 15.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(
                width: 115.w,
                child: TextField(
                  cursorColor: Appcolors.lightcolorstheme.secondary,
                  decoration: InputDecoration(
                    hintText: widget.text2,
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
