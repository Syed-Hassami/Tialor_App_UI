import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/presentation/Product_Details/tiles/plus_minus_container/minus_container.dart';
import 'package:tailor_app/screens/presentation/Product_Details/tiles/plus_minus_container/plus_container.dart';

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
            fontSize: 15.sp,
          ),
        ),
        Text(
          'Rp 170.000',
          style: GoogleFonts.titilliumWeb(
            fontWeight: FontWeight.bold,
            fontSize: 15.sp,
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
            MinusContainer(),
            Text(
              ' 1 ',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.w500,
                fontSize: 12.sp,
              ),
            ),
            PlusContainer(),
          ],
        ),
      ],
    );
  }
}
