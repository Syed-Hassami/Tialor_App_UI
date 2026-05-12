import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class PlusContainer extends StatelessWidget {
  final VoidCallback onTap;

  const PlusContainer({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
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
              height: 2,
              width: 7,
              color: Appcolors.lightcolorstheme.surface,
            ),
            Transform.rotate(
              angle: 1.57,
              child: Container(
                height: 2,
                width: 7,
                color: Appcolors.lightcolorstheme.surface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
