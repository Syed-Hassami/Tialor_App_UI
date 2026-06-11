import 'package:tailor_app/Src/App/util/Imports/imports.dart';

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
        leading: Image.asset('assets/arrow.png').inkonTap(() {
          context.pop();
        }),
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
              child: Align(
                alignment: AlignmentGeometry.topStart,
                child: ProgressContainer02(),
              ),
            ),
            Transform.translate(
              offset: Offset(0, -150),
              child: Container(
                width: 290.w,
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
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // item name + quantity
                            Text(
                              item.name,
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 14.sp,
                              ),
                            ).expended(),
                            // item total price
                            Text(
                              'Rp ${item.totalPrice}',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                              ),
                            ),
                          ],
                        ).paddingOnly(bottom: 10);
                      },
                    ),

                    Divider(thickness: 1),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Service Fee',
                          style: GoogleFonts.titilliumWeb(
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                          ),
                        ),
                        Text(
                          'Rp ${serviceFee.toStringAsFixed(2)}',
                          style: GoogleFonts.titilliumWeb(
                            fontWeight: FontWeight.w600,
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
                  ],
                ).paddingHori(10.w),
              ).center(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PriceDivider(),
            SizedBox(height: 10.h),
            CommonButton(
              ontap: () {
                context.pushto(PaymentScreen());
              },
              text: 'Pay Now',
            ),
          ],
        ),
      ).paddingHori(17.w).paddingOnly(bottom: 10),
    );
  }
}
