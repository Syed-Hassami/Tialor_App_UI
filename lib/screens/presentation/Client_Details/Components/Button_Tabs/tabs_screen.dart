import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class TabsScreen extends StatelessWidget {
  const TabsScreen({
    super.key,
    required this.text,
    required this.onTap,
    required this.isFilled,
    required this.ontap,
  });
  final ValueNotifier<int> ontap;
  final String text;

  final VoidCallback onTap;
  final bool isFilled;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: ontap,
      builder: (context, value, child) {
        return Column(
          children: [
            Row(
              children: [
                InkWell(
                  onTap: onTap,
                  child: Container(
                    height: 30.h,
                    width: 70.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: isFilled == true
                          ? Appcolors.lightcolorstheme.secondary
                          : Colors.grey,
                    ),
                    child: Center(
                      child: Text(
                        text,
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp,
                          color: isFilled == true
                              ? Appcolors.lightcolorstheme.onSecondary
                              : Appcolors.lightcolorstheme.surface,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
