import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/Domain/models/Product_Cart.dart/product_cart.dart';
import 'package:tailor_app/Src/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/Src/data/Resources/Progress_Container/progress_container02.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/data/Resources/Price_&_Divider/price_divider.dart';
import 'package:tailor_app/Src/presentation/Payment_Screen/payment_screen.dart';

class SummaryScreen extends StatefulWidget {
  final List<CartItem> cartItems; //
  final double totalPrice; //

  const SummaryScreen({
    super.key,
    required this.cartItems,
    required this.totalPrice,
  });

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  double get serviceFee => widget.totalPrice * 0.02;
  double get grandTotal => widget.totalPrice + serviceFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Appcolors.lightcolorstheme.primary,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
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
      body: SafeArea(
        child: Column(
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
                    child: Center(child: ProgressContainer02()),
                  ),
                  Positioned(
                    top: 120,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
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
                              ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: widget.cartItems.length,
                                itemBuilder: (context, index) {
                                  final item = widget.cartItems[index];
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 10.h),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        // item name + quantity
                                        Expanded(
                                          child: Text(
                                            item.name,
                                            style: GoogleFonts.titilliumWeb(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.sp,
                                            ),
                                          ),
                                        ),
                                        // item total price
                                        Text(
                                          'Rp ${item.totalPrice}',
                                          style: GoogleFonts.titilliumWeb(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),

                              Divider(thickness: 2),
                              SizedBox(height: 10.h),

                              // ── Subtotal ──
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Subtotal',
                                    style: GoogleFonts.titilliumWeb(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    'Rp ${widget.totalPrice}',
                                    style: GoogleFonts.titilliumWeb(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),

                              // ── Service Fee ──
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Service Fee',
                                    style: GoogleFonts.titilliumWeb(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                  Text(
                                    'Rp ${serviceFee.toStringAsFixed(0)}',
                                    style: GoogleFonts.titilliumWeb(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Total',
                                    style: GoogleFonts.titilliumWeb(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17.sp,
                                    ),
                                  ),
                                  Text(
                                    'Rp $grandTotal ',
                                    style: GoogleFonts.titilliumWeb(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                      color: Colors.deepOrangeAccent,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 330.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: PriceDivider(),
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
      ),
    );
  }
}
