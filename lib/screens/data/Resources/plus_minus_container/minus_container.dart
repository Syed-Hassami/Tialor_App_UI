import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class MinusContainer extends StatefulWidget {
  const MinusContainer({super.key, required Null Function() onTap});
  @override
  State<StatefulWidget> createState() => _PlusMinusContainer();
}

class _PlusMinusContainer extends State<MinusContainer> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 15.h,
          width: 15.w,
          decoration: BoxDecoration(
            border: Border.all(color: Appcolors.lightcolorstheme.surface),
            borderRadius: BorderRadius.circular(50.r),
          ),
          child: Center(
            child: Container(
              height: 1.h,
              width: 5.w,
              decoration: BoxDecoration(
                color: Appcolors.lightcolorstheme.surface,
                border: Border.all(color: Appcolors.lightcolorstheme.surface),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
