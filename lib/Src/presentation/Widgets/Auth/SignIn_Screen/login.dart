import 'package:go_router/go_router.dart';
import 'package:tailor_app/Src/App/util/Imports/imports.dart';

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
        scrolledUnderElevation: 0,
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
                  radius: 17.r,
                ),
              ),
            ],
            onChanged: (value) {},
          ),
          SizedBox(width: 5.w),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 140.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      scale: 0.5,
                      image: AssetImage('assets/machineImage.png'),
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                ),
                Positioned(
                  right: 20,
                  top: 80,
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
            ).paddingHori(5.w),
            LoginOption(notifier: selectedoption),
            SizedBox(height: 20.h),
            ValueListenableBuilder(
              valueListenable: selectedoption,
              builder: (context, value, child) {
                return value == 0 ? emialWidget() : phoneNumber();
              },
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Divider(thickness: 1.w).expended(),
                Text(
                  ' Or SignUp with ',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
                Divider(thickness: 1).expended(),
              ],
            ).paddingHori(30.w).paddingVert(20.h),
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
            SizedBox(height: 20.h),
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
                Text(
                  '  Create account',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Appcolors.lightcolorstheme.surface,
                  ),
                ).inkonTap(() {
                  context.push(Approuter.signUpscreen);
                }),
              ],
            ),
          ],
        ),
      ).paddingHori(15.w),
    );
  }

  Widget emialWidget() {
    return Column(
      children: [
        LogintextField(hint: 'Email Address'),
        SizedBox(height: 15.h),
        LogintextField(hint: 'Password'),
        SizedBox(height: 5.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ForgetButton(
              ontap: () {
                context.push(Approuter.forgetpassword);
              },
            ),
          ],
        ).paddingOnly(right: 20),
        SizedBox(height: 30.h),
        CommonButton(
          ontap: () {
            context.push(Approuter.buttomNavBar);
          },
          text: 'Login',
        ),
      ],
    );
  }

  Widget phoneNumber() {
    return Column(
      children: [
        LogintextField(hint: 'Enter Phone Number'),
        SizedBox(height: 30.w),
        CommonButton(
          ontap: () {
            context.push(Approuter.otp);
          },
          text: 'Send OTP',
        ),
      ],
    );
  }
}
