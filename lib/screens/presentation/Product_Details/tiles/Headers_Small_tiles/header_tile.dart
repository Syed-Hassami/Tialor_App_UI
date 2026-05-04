import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class HeaderSmallTies extends StatelessWidget {
  const HeaderSmallTies({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Batik Furry Tunik Sakura',
          style: GoogleFonts.titilliumWeb(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
          ),
        ),
        Text(
          'Rp 170.000',
          style: GoogleFonts.titilliumWeb(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
          ),
        ),
        Row(
          children: [
            Image.asset('assets/star.png', width: 14.w, fit: BoxFit.cover),
            Text(
              ' 4.6 ',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.w500,
                fontSize: 10.sp,
              ),
            ),
            Text(
              ' 54 Order',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.w500,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(Icons.indeterminate_check_box_outlined, size: 14.sp),
            Text(
              ' 1 ',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.w500,
                fontSize: 11.sp,
              ),
            ),
            Icon(Icons.add_circle_outline, size: 14.sp),
          ],
        ),
      ],
    );
  }
}
