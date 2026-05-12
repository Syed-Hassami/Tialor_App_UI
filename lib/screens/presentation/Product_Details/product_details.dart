import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/Domain/profile_models/profile_model.dart';
import 'package:tailor_app/screens/data/Buttom_Nav_Bar/buttomnavbar.dart';
import 'package:tailor_app/screens/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/My_Order/my_order_screen.dart';
import 'package:tailor_app/screens/presentation/Product_Details/components/Descrition_Tiles/description_tiles.dart';
import 'package:tailor_app/screens/presentation/Product_Details/tiles/Headers_Small_tiles/header_tile.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required, required this.item});
  final ItemsModel item;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,
      appBar: AppBar(
        backgroundColor: Appcolors.lightcolorstheme.primary,
        leading: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ButtomNavBar()),
            );
          },
          child: Image.asset('assets/arrow.png'),
        ),
        centerTitle: true,
        title: Text(
          "Product Details",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 15,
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
                  bottomRight: Radius.circular(50.r),
                  bottomLeft: Radius.circular(50.r),
                ),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 30.h,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        height: 280.h,
                        width: 200.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30.r),
                            topRight: Radius.circular(30.r),
                            bottomLeft: Radius.circular(20.r),
                            bottomRight: Radius.circular(20.r),
                          ),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 3,
                              spreadRadius: 2,
                              offset: Offset(0, 5),
                              color: Colors.grey,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                decoration: BoxDecoration(),
                                child: Image.asset(
                                  widget.item.image,
                                  width: 210.w,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                    bottom: Radius.circular(10.r),
                                  ),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                  ),
                                  child: HeaderSmallTies(
                                    item: widget.item,
                                  ), //ye sub text aur icons hai above container k
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 170.h),
            Divider(thickness: 1),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: Row(
                children: [
                  Container(
                    width: 100.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50.r),
                      border: Border.all(color: Colors.yellow, width: 2.w),
                    ),
                    child: Center(
                      child: Text(
                        'Description',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            DescriptionTiles(), // s main sub description ka data hai //
            SizedBox(height: 20.h),
            SizedBox(
              width: 300.w,
              child: CommonButton(
                ontap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyOrderScreen()),
                  );
                },
                text: 'order',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
