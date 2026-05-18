import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/data/Resources/Progress_Container/progress_container01.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';

class MyOrderScreen02 extends StatefulWidget {
  const MyOrderScreen02({super.key});
  @override
  State<MyOrderScreen02> createState() => _MyOderScreen02();
}

class _MyOderScreen02 extends State<MyOrderScreen02> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.lightcolorstheme.primary,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Image.asset('assets/arrow.png'),
        ),
        centerTitle: true,
        title: Text(
          'My Oder',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 15.sp,
            color: Appcolors.lightcolorstheme.secondary,
          ),
        ),
      ),
      body: Container(
        color: Appcolors.lightcolorstheme.onSecondary,
        child: Column(
          children: [
            Container(
              height: 130.h,
              decoration: BoxDecoration(
                color: Appcolors.lightcolorstheme.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50.r),
                  bottomRight: Radius.circular(50.r),
                ),
              ),
              child: Align(
                alignment: AlignmentGeometry.topCenter,
                child: ProgressContainer01(),
              ),
            ),
            Transform.translate(
              offset: Offset(0, -30),
              child: Container(
                height: 100.h,
                width: 300.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: Appcolors.lightcolorstheme.secondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
