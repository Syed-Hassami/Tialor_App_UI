import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/data/Buttom_Nav_Bar/buttomnavbar.dart';
import 'package:tailor_app/Src/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/presentation/OTP/Components/OTP_Slots/slots.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.primary,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Appcolors.lightcolorstheme.onError,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Container(
                height: 230.h,
                width: 550.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(85),
                    bottomRight: Radius.circular(90),
                  ),
                  color: Appcolors.lightcolorstheme.onError,
                ),
                child: Image.asset('assets/otpimage.png'),
              ),
              SizedBox(height: 30.h),
              Text(
                'OTP VERIFICATION',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.normal,
                  fontSize: 18.sp,
                ),
              ),
              SizedBox(height: 10.h),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Enter the OTP sent to',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: Colors.grey,
                      ),
                    ),
                    TextSpan(
                      text: ' - +91-8976500001',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: Appcolors.lightcolorstheme.surface,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SlotsScreen(),
                  SizedBox(width: 10.w),
                  SlotsScreen(),
                  SizedBox(width: 10.w),
                  SlotsScreen(),
                  SizedBox(width: 10.w),
                  SlotsScreen(),
                  SizedBox(width: 10.w),
                ],
              ),
              SizedBox(height: 30.h),
              Text(
                '00.120 Sec',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Re-send Don’t receive code ?',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      ' Re-send',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Appcolors.lightcolorstheme.surface,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 60.h),
              CommonButton(
                ontap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ButtomNavBar()),
                  );
                },
                text: 'Submit',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
