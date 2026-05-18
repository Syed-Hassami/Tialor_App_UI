import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/data/Buttom_Nav_Bar/buttomnavbar.dart';
import 'package:tailor_app/Src/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/Src/data/Resources/Singleton_Data/singleton.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/presentation/Payment_Done/Components/Done_Button/done_button.dart';
import 'package:tailor_app/Src/presentation/Payment_Screen/payment_screen.dart';

class PaymentConfirmed extends StatefulWidget {
  const PaymentConfirmed({super.key});
  @override
  State<PaymentConfirmed> createState() => _PaymentConfirmed();
}

class _PaymentConfirmed extends State<PaymentConfirmed> {
  //here is list of month to String type month not int(number).
  List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  late String currentDate;
  //  = '${DateTime.now().day}.${DateTime.now().month}.${DateTime.now().year}';//if i dont want to use initState so i will do like this
  late String currentTime;
  // ='${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second}';//if i dont want to use initState so i will do like this
  late String orderId;
  // = Random().nextInt(900000000 + 1000000000).toString();//if i dont want to use initState so i will do like this
  @override
  void initState() {
    super.initState();
    DateTime now = DateTime.now();
    currentDate = '${now.day} ${months[now.month - 1]} ${now.year}';
    int hour = now.hour > 12
        ? now.hour - 12
        : now.hour == 0
        ? 12
        : now.hour;
    String minute = now.minute.toString().padLeft(2, '0');
    String second = now.second.toString().padLeft(2, '0');
    currentTime = '$hour:$minute:$second';
    orderId = Random().nextInt(900000000 + 1000000000).toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Appcolors.lightcolorstheme.primary,
        leading: Image.asset('assets/arrow.png'),
        centerTitle: true,
        title: Text(
          'Confirmed',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 15.sp,
            color: Appcolors.lightcolorstheme.secondary,
          ),
        ),
      ),
      backgroundColor: Appcolors.lightcolorstheme.primary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  'assets/checkicon.png',
                  width: 80.w,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 40.h),
                Container(
                  height: 260.h,
                  width: 300.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: Appcolors.lightcolorstheme.onSecondary,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Payment Detail',
                          style: GoogleFonts.titilliumWeb(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Order No.',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                              ),
                            ),
                            Text(
                              orderId,
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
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
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                              ),
                            ),
                            Text(
                              'Rp ${CartController.instance.totalPrice}',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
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
                              'Date & Time',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                              ),
                            ),
                            Text(
                              '$currentDate - $currentTime',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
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
                              'Payment Method',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                              ),
                            ),
                            Text(
                              'PAYTM',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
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
                              'Name',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                              ),
                            ),
                            Text(
                              'ARI SUGIANTO',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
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
                              'Email',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                              ),
                            ),
                            Text(
                              'arisugianto698@gmail.com',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 14.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
                Text(
                  'A receipt will be sent directly to the email',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w300,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 70.h),
                CommonButton(
                  ontap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PaymentScreen()),
                    );
                  },
                  text: 'Review',
                ),
                SizedBox(height: 10.h),
                DoneButton(
                  ontap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ButtomNavBar()),
                    );
                  },
                  text: 'Done',
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
