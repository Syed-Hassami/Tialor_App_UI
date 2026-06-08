import 'package:go_router/go_router.dart';
import 'package:tailor_app/Src/App/util/Imports/imports.dart';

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
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 30.h),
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
                        context.push(Approuter.buttomNavBar);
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
                        Text(
                          '  LOGIN',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                            color: Appcolors.lightcolorstheme.surface,
                          ),
                        ).inkonTap(() {
                          context.push(Approuter.signInscreen);
                        }),
                      ],
                    ),
                  ],
                ),
              ),
            ).expended(),
          ],
        ).paddingHori(10.w).paddingVert(10.h),
      ),
    );
  }
}
