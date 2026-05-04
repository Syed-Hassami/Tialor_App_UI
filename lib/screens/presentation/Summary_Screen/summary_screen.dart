import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/Payment_Screen/payment_screen.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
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
          "Summary",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 15.sp,
            color: Appcolors.lightcolorstheme.secondary,
          ),
        ),
      ),

      body: Column(
        children: [
          Container(
            height: 200.h,
            decoration: BoxDecoration(
              color: Appcolors.lightcolorstheme.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50.r),
                bottomRight: Radius.circular(50.r),
              ),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: 20,
                  left: 0,
                  right: 0,
                  child: Center(child: Image.asset('assets/progress.png')),
                ),
                Positioned(
                  top: 120,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      height: 330.h,
                      width: 330.w,
                      decoration: BoxDecoration(
                        color: Appcolors.lightcolorstheme.onSecondary,
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 5,
                            spreadRadius: -2,
                            offset: Offset(0, 5),
                            color: Colors.grey,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 10.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Summary',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.bold,
                                fontSize: 24.sp,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Batik Furry Tunik Sakura',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.sp,
                                  ),
                                ),
                                Text(
                                  'Rp 170.000',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Gamis Brokat',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.sp,
                                  ),
                                ),
                                Text(
                                  'Rp 200.000',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Gamis Crinkle Airflow',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.sp,
                                  ),
                                ),
                                Text(
                                  'Rp 195.000',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Shimmer',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.sp,
                                  ),
                                ),
                                Text(
                                  'Rp 125.000',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Divider(thickness: 2),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Subtotal',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.sp,
                                  ),
                                ),
                                Text(
                                  'Rp690.000',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Services Fee',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.sp,
                                  ),
                                ),
                                Text(
                                  'Rp3.988',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17.sp,
                                  ),
                                ),
                                Text(
                                  'Rp693.000',
                                  style: GoogleFonts.titilliumWeb(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 330),
          Column(
            children: [
              SizedBox(
                width: 300,
                child: Divider(
                  thickness: 2.w,
                  color: Appcolors.lightcolorstheme.secondary,
                ),
              ),
              SizedBox(height: 5.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    'Total',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 17.sp,
                    ),
                  ),
                  Text(
                    'Rp 693.988',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 30.h),
          CommonButton(
            ontap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PaymentScreen()),
              );
            },
            text: 'Pay Now',
          ),
        ],
      ),
    );
  }
}
