import 'package:tailor_app/Src/App/util/Imports/imports.dart';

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
        scrolledUnderElevation: 0,
        backgroundColor: Appcolors.lightcolorstheme.primary,
        leading: InkWell(
          onTap: () {
            context.pushto(ButtomNavBar());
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
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                Container(height: 300.h),
                Container(
                  height: 200.h,
                  decoration: BoxDecoration(
                    color: Appcolors.lightcolorstheme.primary,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50.r),
                      bottomRight: Radius.circular(50.r),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, 40),
                  child: Container(
                    height: 240.h,
                    width: 180.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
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
                        Image.asset(
                          widget.item.image,
                          width: 210.w,
                          fit: BoxFit.fill,
                        ).expendedflex(2),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(10.r),
                            ),
                            color: Colors.white,
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: HeaderSmallTies(item: widget.item),
                          ),
                        ).expendedflex(1),
                      ],
                    ),
                  ).center(),
                ),
              ],
            ),
            Divider(thickness: 1),
            SizedBox(height: 5.h),

            Row(
              children: [
                Container(
                  width: 100.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.r),
                    border: Border.all(color: Colors.yellow, width: 2.w),
                  ),
                  child: Text(
                    'Description',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ).center(),
                ),
              ],
            ).paddingOnly(left: 20),
            DescriptionTiles(),
            SizedBox(height: 20.h),
            SizedBox(
              width: 300.w,
              child: CommonButton(
                ontap: () {
                  context.pushto(MyOrderScreen());
                },
                text: 'Order',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
