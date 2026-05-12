import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/Domain/models/Product_Cart.dart/product_cart.dart';
import 'package:tailor_app/screens/Domain/profile_models/profile_model.dart';
import 'package:tailor_app/screens/data/Resources/Singleton_Data/singleton.dart';
import 'package:tailor_app/screens/data/Resources/plus_minus_container/minus_container.dart';
import 'package:tailor_app/screens/data/Resources/plus_minus_container/plus_container.dart';

class HeaderSmallTies extends StatefulWidget {
  const HeaderSmallTies({super.key, required this.item});
  final ItemsModel item;

  @override
  State<HeaderSmallTies> createState() => _HeaderSmallTiesState();
}

class _HeaderSmallTiesState extends State<HeaderSmallTies> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.item.title,
          style: GoogleFonts.titilliumWeb(
            fontWeight: FontWeight.bold,
            fontSize: 12.sp,
          ),
        ),
        Text(
          widget.item.text02,
          style: GoogleFonts.titilliumWeb(
            fontWeight: FontWeight.bold,
            fontSize: 12.sp,
          ),
        ),
        Row(
          children: [
            Image.asset('assets/star.png', width: 14.w, fit: BoxFit.cover),
            Text(
              ' 4.6 ',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.w500,
                fontSize: 10.sp,
              ),
            ),
            Text(
              ' 54 Order',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.w500,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            MinusContainer(
              onTap: () {
                CartController.instance.decreaseItem(widget.item.text02);
              },
            ),
            SizedBox(width: 3),
            ValueListenableBuilder(
              valueListenable: CartController.instance.cartItems,
              builder: (context, value, child) {
                int quantity = CartController.instance.getQuantity(
                  widget.item.id.toString(),
                );

                return Text(quantity.toString());
              },
            ),
            SizedBox(width: 3),
            PlusContainer(
              onTap: () {
                print('button cliked');
                CartController.instance.addItem(
                  CartItem(
                    id: widget.item.id.toString(),
                    name: widget.item.title,
                    image: widget.item.image,
                    price: 170.0,
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
