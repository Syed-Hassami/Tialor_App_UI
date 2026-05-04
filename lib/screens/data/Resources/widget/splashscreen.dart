import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/SignUp_Screen/signup.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignUpScreen()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.primary,
      body: SizedBox(
        child: Stack(
          children: [
            Positioned(
              bottom: -40.h,
              left: -120.w,
              child: Container(
                height: 450.h,
                width: 680.w,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/machineImage.png'),
                    opacity: 0.1,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 320,
              left: 40,
              child: Container(
                height: 170.h,
                width: 230.w,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/machineImage.png'),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 350,
              left: 230,
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: ' CallMe\n',
                      style: GoogleFonts.abel(
                        color: Colors.black,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextSpan(
                      text: ' TAILOR',
                      style: GoogleFonts.changaOne(
                        color: Colors.black,
                        fontSize: 26,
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
    );
  }
}
