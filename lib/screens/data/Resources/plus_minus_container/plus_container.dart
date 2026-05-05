import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class PlusContainer extends StatefulWidget {
  const PlusContainer({super.key});
  @override
  State<StatefulWidget> createState() => _PlusMinusContainer();
}

class _PlusMinusContainer extends State<PlusContainer> {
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
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 3,
                width: 10,
                color: Appcolors.lightcolorstheme.surface,
              ),
              Transform.rotate(
                angle: 1.57,
                child: Container(
                  height: 3,
                  width: 7,
                  color: Appcolors.lightcolorstheme.surface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
