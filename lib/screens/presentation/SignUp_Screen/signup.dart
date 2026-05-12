import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Buttom_Nav_Bar/buttomnavbar.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/screens/presentation/LoginScreen/login.dart';
import 'package:tailor_app/screens/presentation/SignUp_Screen/Components/textfield/textfield.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sign Up !',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w900,
                  fontSize: 25.sp,
                ),
              ),
              Text(
                'Create account by filling the form below .',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w500,
                  fontSize: 13.sp,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 23.w,
                      vertical: 30.h,
                    ),
                    child: Column(
                      children: [
                        SignUptextfield(hinttext: 'Enter name'),
                        SizedBox(height: 15.h),
                        SignUptextfield(hinttext: 'Enter email'),
                        SizedBox(height: 15.h),
                        SignUptextfield(hinttext: 'Enter phone number'),
                        SizedBox(height: 15.h),
                        SignUptextfield(hinttext: 'Password'),
                        SizedBox(height: 15.h),
                        SignUptextfield(hinttext: 'Enter pan number'),
                        SizedBox(height: 15.h),
                        SignUptextfield(hinttext: 'Residential Address'),
                        SizedBox(height: 50.h),
                        CommonButton(
                          ontap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ButtomNavBar(),
                              ),
                            );
                          },
                          text: 'Create Account',
                        ),
                        SizedBox(height: 50.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Do you have already have account ?',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                                color: Appcolors.lightcolorstheme.surface,
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                '  LOGIN',
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.sp,
                                  color: Appcolors.lightcolorstheme.surface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
