import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/Fotget_Password/forgetscreen.dart';
import 'package:tailor_app/screens/presentation/LoginScreen/Components/Forget_Password_Button/forgetpassword.dart';
import 'package:tailor_app/screens/presentation/LoginScreen/Components/Login_Options/options.dart';
import 'package:tailor_app/screens/presentation/LoginScreen/Components/Textfield/logintext.dart';
import 'package:tailor_app/screens/presentation/SignUp_Screen/signup.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

ValueNotifier<int> selectedoption = ValueNotifier(0);

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.primary,
      appBar: AppBar(
        toolbarHeight: 80.h,
        backgroundColor: Appcolors.lightcolorstheme.primary,
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Login Account',
                  style: GoogleFonts.raleway(
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ),
                SizedBox(width: 6.w),
                Image.asset('assets/User.png', width: 20.w, height: 20.h),
              ],
            ),
            Text(
              'Hello , welcome back to our account !',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
                fontSize: 13.sp,
              ),
            ),
          ],
        ),
        actions: [
          DropdownButton(
            value: '',
            icon: Icon(Icons.arrow_drop_down, color: Colors.black, size: 25.sp),
            items: [
              DropdownMenuItem(
                value: '',
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/flag.png'),
                  radius: 20.r,
                ),
              ),
            ],
            onChanged: (value) {},
          ),
          SizedBox(width: 5.w),
        ],
      ),
      body: Expanded(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Stack(
                  children: [
                    Container(
                      height: 170.h,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          scale: 0.5,
                          image: AssetImage('assets/machineImage.png'),
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 29,
                      top: 90,
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: ' CallMe\n',
                              style: GoogleFonts.abel(
                                color: Colors.black,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            TextSpan(
                              text: ' TAILOR',
                              style: GoogleFonts.changaOne(
                                color: Colors.black,
                                fontSize: 30.sp,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              LoginOption(notifier: selectedoption),
              SizedBox(height: 30.h),
              ValueListenableBuilder(
                valueListenable: selectedoption,
                builder: (context, value, child) {
                  return value == 0 ? emialWidget() : phoneNumber();
                },
              ),
              SizedBox(height: 15),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 10.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: Divider(thickness: 1.w)),
                    Text(
                      ' Or SignUp with ',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
                        color: Colors.grey,
                      ),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/googlelogo.png'),
                  Text(
                    ' Google',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Do Not register yet ?',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpScreen()),
                      );
                    },
                    child: Text(
                      '  Create account',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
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
    );
  }

  Widget emialWidget() {
    return Column(
      children: [
        LogintextField(hint: 'Email Address'),
        SizedBox(height: 15.h),
        LogintextField(hint: 'Password'),
        SizedBox(height: 5.h),
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ForgetButton(
                ontap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Forgetscreen()),
                  );
                },
              ),
            ],
          ),
        ),
        SizedBox(height: 40.h),
        CommonButton(ontap: () {}, text: 'Login'),
      ],
    );
  }

  Widget phoneNumber() {
    return Column(
      children: [
        LogintextField(hint: 'Enter Phone Number'),
        SizedBox(height: 5.h),
        SizedBox(height: 40.w),
        CommonButton(ontap: () {}, text: 'Send OTP'),
      ],
    );
  }
}
