import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Singleton_Data/singleton.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class PriceDivider extends StatefulWidget {
  const PriceDivider({super.key});
  @override
  State<StatefulWidget> createState() => _PriceDivider();
}

class _PriceDivider extends State<PriceDivider> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 270.w,
          child: Divider(
            thickness: 2,
            color: Appcolors.lightcolorstheme.secondary,
          ),
        ),
        SizedBox(height: 5.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total price',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
            ValueListenableBuilder(
              builder: (context, cart, _) {
                return Text(
                  'Rp ${CartController.instance.totalPrice.toStringAsFixed(0)}',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    color: Appcolors.lightcolorstheme.secondary,
                  ),
                );
              },
              valueListenable: CartController.instance.cartItems,
            ),
          ],
        ),
      ],
    );
  }
}
