import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class DesignListScreen extends StatelessWidget {
  const DesignListScreen({
    super.key,
    required this.imagepath,
    required this.text01,
    required this.text02,
  });
  final String imagepath;
  final String text01;
  final String text02;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      width: 120,
      decoration: BoxDecoration(
        color: Appcolors.lightcolorstheme.secondary,
        borderRadius: BorderRadius.circular(25.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 2,
            offset: Offset(0, 1),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
              ),
              child: Image.asset(imagepath, width: 130, fit: BoxFit.fill),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(10),
                ),
                border: Border.all(color: Colors.grey),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Text(
                    text01,
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 9,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Text(
                          'News',
                          style: GoogleFonts.titilliumWeb(
                            fontWeight: FontWeight.w600,
                            fontSize: 10.sp,
                            color: const Color.fromARGB(255, 228, 179, 2),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.access_time_rounded, size: 14),
                      SizedBox(width: 5.w),
                      Text(
                        text02,
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.w600,
                          fontSize: 9.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
