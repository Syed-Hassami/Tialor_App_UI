import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class ProgressContainer01 extends StatefulWidget {
  const ProgressContainer01({super.key});
  @override
  State<StatefulWidget> createState() => _ProgressContainer();
}

class _ProgressContainer extends State<ProgressContainer01> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 25.h,
          width: 25.w,
          decoration: BoxDecoration(
            color: Appcolors.lightcolorstheme.secondary,
            borderRadius: BorderRadius.circular(50.r),
          ),
          child: Center(
            child: Icon(
              Icons.check,
              size: 17,
              color: Appcolors.lightcolorstheme.onSecondary,
            ),
          ),
        ),
        Container(
          height: 2.h,
          width: 100.w,
          decoration: BoxDecoration(
            color: Appcolors.lightcolorstheme.secondary,
            borderRadius: BorderRadius.circular(50.r),
          ),
        ),
        Container(
          height: 25.h,
          width: 25.w,
          decoration: BoxDecoration(
            color: Appcolors.lightcolorstheme.secondary,
            borderRadius: BorderRadius.circular(50.r),
          ),
          child: Center(
            child: Icon(
              Icons.circle,
              size: 14,
              color: Appcolors.lightcolorstheme.onSecondary,
            ),
          ),
        ),
        Container(
          height: 2.h,
          width: 100.w,
          decoration: BoxDecoration(
            color: Appcolors.lightcolorstheme.secondary,
            borderRadius: BorderRadius.circular(50.r),
          ),
        ),
        Container(
          height: 25.h,
          width: 25.w,
          decoration: BoxDecoration(
            color: Appcolors.lightcolorstheme.secondary,
            borderRadius: BorderRadius.circular(50.r),
          ),
          child: Center(
            child: Icon(
              Icons.circle,
              size: 14,
              color: Appcolors.lightcolorstheme.onSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
