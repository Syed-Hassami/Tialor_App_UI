import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/Domain/models/Client_Screen_Model/client_screen_model.dart';
import 'package:tailor_app/screens/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/Client_Details/Components/Button_Tabs/tabs_screen.dart';
import 'package:tailor_app/screens/presentation/Client_Details/Components/Rating_Star/rating_star.dart';
import 'package:tailor_app/screens/presentation/My_Order/my_order_screen.dart';
import 'package:tailor_app/screens/presentation/Product_Details/tiles/main_container/maincontainer.dart';
import 'package:tailor_app/screens/presentation/Client_Details/Components/Listtiles/listtiles_screen.dart';

class ClientProfileScreen extends StatefulWidget {
  const ClientProfileScreen({super.key});

  @override
  State<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

ValueNotifier<int> onselect = ValueNotifier(0);

class _ClientProfileScreenState extends State<ClientProfileScreen> {
  // final itemlist = [0];
  List<ClientModel> itemlist = [
    ClientModel(
      text1: 'ATASAN',
      text2: 'Oder 7-pengerjaan - 2 hari',
      ontap: () {},
    ),
    ClientModel(
      text1: 'BAWAHAN',
      text2: 'Order 4 - pengerjaan ~ 2 hari',
      ontap: () {},
    ),
    ClientModel(
      text1: 'TERUSAN',
      text2: 'Order 8 - pengerjaan ~ 2 hari',
      ontap: () {},
    ),
    ClientModel(
      text1: 'PERBAIKAN',
      text2: 'Order 4 - pengerjaan ~ 2 hari',
      ontap: () {},
    ),
  ];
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
          "Product Details",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 15.sp,
            color: Appcolors.lightcolorstheme.secondary,
          ),
        ),
        actions: [
          Image.asset(
            'assets/profileshare.png',
            width: 25.w,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 5.w),
        ],
      ),

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Maincontainer(),
            SizedBox(height: 20.h),
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Description',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Forl all your sewing needs',
                            style: GoogleFonts.titilliumWeb(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                            ),
                          ),
                          InkWell(
                            onTap: () {},
                            child: Text(
                              'Lihat Semua',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Divider(height: 20.h, thickness: 2.w),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nilai & Ulasan',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.bold,
                          fontSize: 17.sp,
                        ),
                      ),
                      Text(
                        'Arista',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.w500,
                          fontSize: 10.sp,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      RatingStar(),
                      SizedBox(height: 5.h),
                      Text(
                        'Lorem ipsum, atau ringkasnya lipsum, adalah teks standar yang ditempatkan untuk mendemostrasikan elemen grafis atau presentasi visual seperti font, tipografi, dan tata letak',
                        style: GoogleFonts.titilliumWeb(
                          fontWeight: FontWeight.w500,
                          fontSize: 10.sp,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () {},
                            child: Text(
                              'Lihat Semua',
                              style: GoogleFonts.titilliumWeb(
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Divider(height: 20, thickness: 2),
                Text(
                  'Jasa Jahit & Permak',
                  style: GoogleFonts.titilliumWeb(
                    fontWeight: FontWeight.bold,
                    fontSize: 17.sp,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 10),
                  child: ValueListenableBuilder(
                    valueListenable: onselect,
                    builder: (context, value, child) {
                      return onselect.value == 2
                          ? listshow()
                          : Text('we will be right back');
                    },
                  ),
                ),
                SizedBox(height: 5.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Koleksi El Modiste',
                      style: GoogleFonts.titilliumWeb(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5.h),
                ValueListenableBuilder(
                  valueListenable: onselect,
                  builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TabsScreen(
                          text: 'Pakaian',
                          onTap: () {
                            ValueNotifier;
                            onselect.value = 0;
                          },
                          ontap: onselect,
                          isFilled: onselect.value == 0,
                        ),
                        TabsScreen(
                          onTap: () {
                            ValueNotifier;
                            onselect.value = 1;
                          },
                          text: 'Aksesoris',
                          ontap: onselect,
                          isFilled: onselect.value == 1,
                        ),
                        TabsScreen(
                          onTap: () {
                            ValueNotifier;
                            onselect.value = 2;
                          },
                          text: 'Bahan',
                          ontap: onselect,
                          isFilled: onselect.value == 2,
                        ),
                        TabsScreen(
                          onTap: () {
                            ValueNotifier;
                            onselect.value = 3;
                          },
                          text: 'Wearable',
                          ontap: onselect,
                          isFilled: onselect.value == 3,
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: 10.h),
                Container(
                  height: 70.h,
                  width: 375.w,
                  decoration: BoxDecoration(
                    color: Appcolors.lightcolorstheme.onSecondary,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        spreadRadius: 3,
                        offset: Offset(5, 0),
                        blurStyle: BlurStyle.inner,
                        color: const Color.fromARGB(255, 184, 175, 175),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 10.w),
                      Image.asset('assets/chat.png'),
                      SizedBox(width: 10.w),
                      SizedBox(
                        width: 300.w,
                        child: CommonButton(
                          ontap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyOrderScreen(),
                              ),
                            );
                          },
                          text: 'order',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget listshow() {
    return ListView.builder(
      padding: EdgeInsets.only(left: 15, right: 15),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: itemlist.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            ListtilesScreen(
              ontap: () {},
              text1: itemlist[index].text1,
              text2: itemlist[index].text2,
            ),
            SizedBox(height: 5.h),
          ],
        );
      },
    );
  }
}
