import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/Domain/profile_models/profile_model.dart';
import 'package:tailor_app/Src/data/Common/Comman_Button/comman_button.dart';
import 'package:tailor_app/Src/data/Common/Extensions/extensions.dart';
import 'package:tailor_app/Src/data/Common/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/presentation/Client_Details/Components/Button_Tabs/tabs_screen.dart';
import 'package:tailor_app/Src/presentation/Client_Details/Tiles/Rating_Star/rating_star.dart';
import 'package:tailor_app/Src/presentation/Client_Details/Components/Client_Header_Con/clientheadercontainer.dart';
import 'package:tailor_app/Src/presentation/Client_Details/Components/Listtiles/listtiles_screen.dart';
import 'package:tailor_app/Src/presentation/My_Order/my_order_screen.dart';

class ClientProfileScreen extends StatefulWidget {
  const ClientProfileScreen({super.key, required this.item});
  final ItemsModel item;
  @override
  State<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

class _ClientProfileScreenState extends State<ClientProfileScreen> {
  ValueNotifier<int> onselect = ValueNotifier(0);
  // final itemlist = [0];
  List itemlist = [
    (text1: 'ATASAN', text2: 'Oder 7-pengerjaan - 2 hari', ontap: () {}),
    (text1: 'BAWAHAN', text2: 'Order 4 - pengerjaan ~ 2 hari', ontap: () {}),
    (text1: 'TERUSAN', text2: 'Order 8 - pengerjaan ~ 2 hari', ontap: () {}),
    (text1: 'PERBAIKAN', text2: 'Order 4 - pengerjaan ~ 2 hari', ontap: () {}),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,

      //this can fix the floating action button/ will be not hiding when scrolling up/down...
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: 70.h,
        width: 365.w,
        decoration: BoxDecoration(
          color: Appcolors.lightcolorstheme.onSecondary,
          boxShadow: [
            BoxShadow(
              blurRadius: 3,
              spreadRadius: 1,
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
                    MaterialPageRoute(builder: (context) => MyOrderScreen()),
                  );
                },
                text: 'order',
              ),
            ),
          ],
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            floating: true,
            snap: true,
            stretch: true,
            pinned: true,
            expandedHeight: 100,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                "Product Details",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp,
                  color: Appcolors.lightcolorstheme.secondary,
                ),
              ),
              centerTitle: true,
            ),
            backgroundColor: Appcolors.lightcolorstheme.primary,
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Image.asset('assets/arrow.png'),
            ),
            actions: [
              Image.asset(
                'assets/profileshare.png',
                width: 25.w,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 10.w),
            ],
          ),
          SliverToBoxAdapter(child: ProfileHeaderCon(item: widget.item)),
          SliverToBoxAdapter(child: SizedBox(height: 20.h)),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Description',
                  style: GoogleFonts.titilliumWeb(
                    fontWeight: FontWeight.bold,
                    fontSize: 17.sp,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Forl all your sewing needs',
                      style: GoogleFonts.titilliumWeb(
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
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
            ).paddingHori(20),
          ),
          SliverToBoxAdapter(
            child: Divider(height: 20.h, thickness: 2.w),
          ),
          SliverToBoxAdapter(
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
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 5.h),
                RatingStar(),
                SizedBox(height: 5.h),
                Text(
                  'Lorem ipsum, atau ringkasnya lipsum, adalah teks standar yang ditempatkan untuk mendemostrasikan elemen grafis atau presentasi visual seperti font, tipografi, dan tata letak',
                  style: GoogleFonts.titilliumWeb(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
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
            ).paddingHori(20),
          ),
          SliverToBoxAdapter(child: Divider(height: 20, thickness: 2)),
          SliverToBoxAdapter(
            child: Text(
              'Jasa Jahit & Permak',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.bold,
                fontSize: 17.sp,
              ),
            ).center().paddingAll(10),
          ),
          SliverToBoxAdapter(
            child: ValueListenableBuilder<int>(
              valueListenable: onselect,
              builder: (context, value, child) {
                return onselect.value == 2
                    ? listshow()
                    : Text('we will be right back').center().paddingAll(10);
              },
            ).paddingHori(25.w).paddingVert(10.h),
          ),

          SliverToBoxAdapter(
            child: Text(
              'Koleksi El Modiste',
              style: GoogleFonts.titilliumWeb(
                fontWeight: FontWeight.bold,
                fontSize: 17.sp,
              ),
            ).paddingHori(20.w),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 5.h)),
          SliverToBoxAdapter(
            child: ValueListenableBuilder<int>(
              valueListenable: onselect,
              builder: (context, value, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TabsScreen(
                      text: 'Pakaian',
                      onTap: () {
                        onselect.value = 0;
                      },
                      ontap: onselect,
                      isFilled: onselect.value == 0,
                    ),
                    TabsScreen(
                      onTap: () {
                        onselect.value = 1;
                      },
                      text: 'Aksesoris',
                      ontap: onselect,
                      isFilled: onselect.value == 1,
                    ),
                    TabsScreen(
                      onTap: () {
                        onselect.value = 2;
                      },
                      text: 'Bahan',
                      ontap: onselect,
                      isFilled: onselect.value == 2,
                    ),
                    TabsScreen(
                      onTap: () {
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
          ),
          SliverToBoxAdapter(child: SizedBox(height: 100.h)),
        ],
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
