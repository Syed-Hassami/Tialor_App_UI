import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/OTP/otp.dart';
import 'package:tailor_app/screens/presentation/SignUp_Screen/Components/textfield/textfield.dart';

class Forgetscreen extends StatefulWidget {
  const Forgetscreen({super.key});

  @override
  State<Forgetscreen> createState() => _ForgetscreenState();
}

class _ForgetscreenState extends State<Forgetscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.primary,
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 250.h,
                  child: Image.asset('assets/bigimage.png', width: 300.w),
                ),
                Row(
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Forget\n',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 24.sp,
                              color: Appcolors.lightcolorstheme.surface,
                            ),
                          ),
                          TextSpan(
                            text: 'Password ?\n',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 24.sp,
                              color: Appcolors.lightcolorstheme.surface,
                            ),
                          ),
                          TextSpan(
                            text: '\n',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 17.sp,
                            ),
                          ),
                          TextSpan(
                            text:
                                'Don’t worry ! It happens. Please enter the phone\nnumber we will send the OTP in this phone number.',
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40.h),
                SignUptextfield(hinttext: 'Enter Phone Number'),
                SizedBox(height: 40.h),
                CommonButton(
                  ontap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OtpScreen()),
                    );
                  },
                  text: 'Continue',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
