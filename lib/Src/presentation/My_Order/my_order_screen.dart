import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/Domain/models/Product_Cart.dart/product_cart.dart';
import 'package:tailor_app/Src/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/Src/data/Resources/Progress_Container/progress_container01.dart';
import 'package:tailor_app/Src/data/Resources/Singleton_Data/singleton.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/data/Resources/Price_&_Divider/price_divider.dart';
import 'package:tailor_app/Src/data/Resources/plus_minus_container/minus_container.dart';
import 'package:tailor_app/Src/data/Resources/plus_minus_container/plus_container.dart';
import 'package:tailor_app/Src/presentation/Summary_Screen/summary_screen.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});
  @override
  State<StatefulWidget> createState() => _MyOrderScreen();
}

class _MyOrderScreen extends State<MyOrderScreen> {
  // List<dynamic> items = List.generate(4, (index) => 'items $index');
  @override
  Widget build(BuildContext contex) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Appcolors.lightcolorstheme.primary,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Image.asset('assets/arrow.png'),
        ),
        centerTitle: true,
        title: Text(
          'My Oder',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 15.sp,
            color: Appcolors.lightcolorstheme.secondary,
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          color: Appcolors.lightcolorstheme.onSecondary,
          child: Column(
            children: [
              Container(
                height: 120.h,
                decoration: BoxDecoration(
                  color: Appcolors.lightcolorstheme.primary,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50.r),
                    bottomRight: Radius.circular(50.r),
                  ),
                ),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ProgressContainer01(),
                ),
              ),
              Expanded(
                child: Transform.translate(
                  offset: Offset(0, -20),
                  child: ValueListenableBuilder(
                    valueListenable: CartController.instance.cartItems,
                    builder: (context, cart, _) {
                      if (cart.isEmpty) {
                        return Center(
                          child: Text(
                            'No item added yet!',
                            style: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }
                      return ListView.builder(
                        itemCount: cart.length,
                        itemBuilder: (context, index) {
                          final item = cart[index];
                          return myorderlist(item);
                        },
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: PriceDivider(),
              ),
              SizedBox(height: 30.h),
              CommonButton(
                ontap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SummaryScreen(
                        cartItems: CartController.instance.cartItems.value,
                        totalPrice: CartController.instance.totalPrice,
                      ),
                    ),
                  );
                },
                text: 'Order',
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
        // child: Column(
        //   children: [

        //   ],
        // ),
      ),
    );
  }

  //here i create a separate widget for order list
  Widget myorderlist(CartItem item) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Column(
        children: [
          Dismissible(
            key: ValueKey(item.id),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) async {
              CartController.instance.removeItem(item.id);
            },
            background: Container(
              margin: EdgeInsets.only(left: 10.w, bottom: 15.h),
              alignment: Alignment.centerRight,
              child: Container(
                height: 110.h,
                width: 60.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: Appcolors.lightcolorstheme.secondary,
                ),
                child: IconButton(
                  onPressed: () {
                    CartController.instance.removeItem(item.id);
                  },
                  icon: Image.asset('assets/deleteicon.png'),
                ),
              ),
            ),
            child: Container(
              height: 100.h,
              decoration: BoxDecoration(
                color: Appcolors.lightcolorstheme.onSecondary,
                borderRadius: BorderRadius.circular(20.r),
                border: Border(
                  top: BorderSide(color: Appcolors.lightcolorstheme.secondary),
                ),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 2,
                    spreadRadius: 0.5,
                    offset: Offset(0, 2),
                    color: Colors.grey,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Image.asset(
                      item.image,
                      width: 70.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                        ),
                      ),
                      Text(
                        'Rp${item.price}',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: Colors.deepOrangeAccent,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Edit',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                            ),
                          ),
                          SizedBox(width: 120.w),
                          Container(
                            height: 25.h,
                            width: 70.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50.r),
                              color: const Color.fromARGB(235, 244, 173, 59),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                MinusContainer(
                                  ontap: () {
                                    CartController.instance.decreaseItem(
                                      //this logic will decrease number
                                      item.id,
                                    );
                                  },
                                ),
                                SizedBox(width: 5.w),
                                Text(
                                  item.quantity.toString(),
                                ), //by default it is zero and with click it will increase
                                SizedBox(width: 5.w),
                                PlusContainer(
                                  onTap: () {
                                    CartController.instance.addItem(
                                      CartItem(
                                        id: item.id,
                                        name: item.name,
                                        image: item.image,
                                        price: item.price,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
