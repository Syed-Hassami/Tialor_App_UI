import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/Payment_Done/payment_done.dart';
import 'package:tailor_app/screens/presentation/Payment_Screen/Components/Calender_CVV_textfield/calender_cvv.dart';
import 'package:tailor_app/screens/presentation/Payment_Screen/Components/Payments_Detials/payments_detials.dart';
import 'package:tailor_app/screens/presentation/Payment_Screen/tiles/Switchs_Package/switch_package.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool isOn = false;
  bool onselect = false;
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

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              height: 150.h,
              decoration: BoxDecoration(
                color: Appcolors.lightcolorstheme.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(70.r),
                  bottomRight: Radius.circular(70.r),
                ),
              ),
              child: Align(
                alignment: Alignment.topCenter,
                child: Image.asset('assets/progress.png'),
              ),
            ),

            SizedBox(height: 20.h),
            PaymentsDetials(
              text: 'Payment Method',
              imagepath: 'assets/cardicon.png',
            ),
            SizedBox(height: 10.h),
            PaymentsDetials(
              text: 'Cardholder Name',
              imagepath: 'assets/personicon.png',
            ),
            SizedBox(height: 10.h),
            PaymentsDetials(
              text: 'Cardnumber',
              imagepath: 'assets/cardicon.png',
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CalenderCvvTextfield(
                    text: 'Expiry',
                    imagepath: 'assets/calendericon.png',
                    text2: 'MM/YY',
                  ),
                  // SizedBox(width: 10.w),
                  CalenderCvvTextfield(
                    text: 'CVV',
                    imagepath: 'assets/calendericon.png',
                    text2: '***',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 27.w),
              child: Column(
                children: [
                  Row(
                    children: [
                      SwitchPackage(
                        value: isOn,
                        onToggle: (bool value) {
                          setState(() {
                            isOn = value;
                          });
                        },
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        'Remember this card',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp,
                          color: isOn
                              ? Appcolors.lightcolorstheme.surface
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      SwitchPackage(
                        value: onselect,
                        onToggle: (bool value) {
                          setState(() {
                            onselect = value;
                          });
                        },
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        'Send receipt to my email',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp,
                          color: onselect
                              ? Appcolors.lightcolorstheme.surface
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    width: 250.w,
                    child: Divider(
                      thickness: 2,
                      color: Appcolors.lightcolorstheme.secondary,
                    ),
                  ),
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
                      Text(
                        'Rp 693.988',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                          color: Appcolors.lightcolorstheme.secondary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  CommonButton(
                    ontap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PaymentDone()),
                      );
                    },
                    text: 'Pay Now',
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
