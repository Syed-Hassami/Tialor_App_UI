import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class ListviewDataSreen extends StatelessWidget {
  const ListviewDataSreen({
    super.key,
    required this.imagepath,
    required this.text,
    required this.rating,
  });
  final String imagepath;
  final String text;
  final double? rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      width: 120.w,
      decoration: BoxDecoration(
        color: Appcolors.lightcolorstheme.secondary,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 2,
            offset: Offset(0, 1),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  // width: double.infinity,
                  decoration: BoxDecoration(
                    color: Appcolors.lightcolorstheme.secondary,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(70.r),
                        border: Border.all(
                          color: const Color.fromARGB(255, 244, 185, 7),
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(child: Image.asset(imagepath)),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(10.r),
                    ),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Text(
                        text,
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.bold,
                          fontSize: 10.sp,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 15.w),
                            SizedBox(width: 3.w),
                            Text(
                              rating!.toString(),
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 10.sp,
                              ),
                            ),
                            Text(
                              '  |  ',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 10.sp,
                              ),
                            ),
                            Image.asset('assets/check.png'),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/profileshirt.png',
                              width: 15.w,
                              fit: BoxFit.contain,
                            ),
                            Text(
                              ' 153 order',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 10.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: -15,
            top: -10,
            child: Container(
              height: 50.h,
              width: 50.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
              ),
              child: Image.asset('assets/check.png'),
            ),
          ),
        ],
      ),
    );
  }
}
