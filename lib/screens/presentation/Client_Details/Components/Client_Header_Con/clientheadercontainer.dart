import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/Domain/profile_models/profile_model.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class ClienHeadercontainer extends StatefulWidget {
  const ClienHeadercontainer({super.key, required this.item});
  final ItemsModel item;

  @override
  State<ClienHeadercontainer> createState() => _ClienHeadercontainerState();
}

class _ClienHeadercontainerState extends State<ClienHeadercontainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.h,
      decoration: BoxDecoration(color: Appcolors.lightcolorstheme.primary),
      child: Padding(
        padding: EdgeInsets.only(left: 20),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                border: Border.all(
                  color: const Color.fromARGB(255, 255, 230, 2),
                  width: 2.w,
                ),
              ),
              child: Image.asset(widget.item.image),
            ),
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.item.title,
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Container(
                    height: 30.h,
                    width: 70.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: const Color.fromARGB(255, 141, 198, 245),
                    ),
                    child: Row(
                      children: [
                        Text(' '),
                        Image.asset(
                          'assets/check.png',
                          width: 20.w,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          ' Verfied',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 8.sp,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Row(
                    children: [
                      Image.asset(
                        'assets/star.png',
                        width: 20.w,
                        fit: BoxFit.cover,
                      ),
                      Text(' | '),
                      Text(
                        'Home Service',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.w500,
                          fontSize: 10.sp,
                        ),
                      ),
                      Text(' | '),
                      Text(
                        'Drof Off',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.w500,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                  Row(
                    children: [
                      Image.asset(
                        'assets/location.png',
                        width: 20,
                        fit: BoxFit.cover,
                      ),
                      Text(
                        ' Pamekasan Jawa Timur',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.w500,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
