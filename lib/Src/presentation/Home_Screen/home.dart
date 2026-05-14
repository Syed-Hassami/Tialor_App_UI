import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/Domain/profile_models/profile_model.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/presentation/Client_Details/client_Profile/client_profile.dart';
import 'package:tailor_app/Src/presentation/Home_Screen/components/Design_List/designlist.dart';
import 'package:tailor_app/Src/presentation/Home_Screen/components/Proflie_List/listview_images.dart';
import 'package:tailor_app/Src/presentation/Home_Screen/tiles/Stack_Container/con_stack.dart';
import 'package:tailor_app/Src/presentation/Product_Details/product_details.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});
  final List<ItemsModel> items = [];

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ItemsModel> items = [
    ItemsModel(
      image: 'assets/profilelistImage01.png',
      title: 'Rumah Mode Edelweis',
      rating: 5.0,
      text02: '',
      id: '1',
    ),
    ItemsModel(
      image: 'assets/profilelistImage02.png',
      title: 'El Modiste',
      rating: 5.0,
      text02: '',
      id: '2',
    ),
    ItemsModel(
      image: 'assets/profilelistImage03.png',
      title: 'Rumah Mode Edelweis',
      rating: 5.0,
      text02: '',
      id: '3',
    ),
    ItemsModel(
      image: 'assets/profilelistImage02.png',
      title: 'El Modiste',
      rating: 5.0,
      text02: '',
      id: '4',
    ),
  ];

  List<ItemsModel> item01 = [
    ItemsModel(
      image: 'assets/design01.png',
      title: 'Tren Baju Batik Wanita\nUntuk Setelan Kantor',
      rating: 5.0,
      text02: '2 bulan yang lalu',
      id: '1',
    ),
    ItemsModel(
      image: 'assets/design02.png',
      title: 'Ide Outfit Untuk Kencan \nSama Doi',
      rating: 5.0,
      text02: '5 bulan yang lalu',
      id: '2',
    ),
    ItemsModel(
      image: 'assets/design03.png',
      title: 'Dari Simple Sampai\nNyentrik, Ini 2022 Tren',
      rating: 5.0,
      text02: '7 bulan yang lalu',
      id: '3',
    ),
    ItemsModel(
      image: 'assets/design02.png',
      title: 'Ide Outfit Untuk Kencan \nSama Doi',
      rating: 5.0,
      text02: '5 bulan yang lalu',
      id: '4',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,
      body: CustomScrollView(
        slivers: [
          // ── 1. SliverAppBar (replaces AppBar + handles scroll behaviour) ──
          SliverAppBar(
            expandedHeight: 100.h,
            stretch: true,
            scrolledUnderElevation: 0,
            automaticallyImplyLeading: false,
            backgroundColor: Appcolors.lightcolorstheme.primary,
            // toolbarHeight: 70.h,
            floating: true, // re-appears as soon as you scroll up
            snap: true, // snaps fully open (works only with floating: true)
            pinned: true, // uncomment instead if you want it always visible
            title: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Image.asset(
                      'assets/machineImage.png',
                      width: 120.w,
                      height: 95.h,
                    ),
                    Positioned(
                      left: 90,
                      top: 15,
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: ' CallMe\n',
                              style: GoogleFonts.abel(
                                color: Colors.black,
                                fontSize: 26.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            TextSpan(
                              text: ' TAILOR',
                              style: GoogleFonts.changaOne(
                                color: Colors.black,
                                fontSize: 26.sp,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              Image.asset(
                'assets/notifications.png',
                width: 30.w,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 10.w),
            ],
          ),

          // ── 2. ConStack banner ──
          SliverToBoxAdapter(child: ConStack()),

          SliverToBoxAdapter(child: SizedBox(height: 80.h)),

          // ── 3. "Penjahit Rekomendasi" header ──
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Penjahit Rekomendasi',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.sp,
                    ),
                  ),
                  Text(
                    'Lihat Semua',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // ── 4. Horizontal tailor list ──
          SliverToBoxAdapter(
            child: SizedBox(
              height: 180.h,
              child: ListView.builder(
                padding: EdgeInsets.only(left: 15.w, bottom: 5.h),
                scrollDirection: Axis.horizontal,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ClientProfileScreen(item: item),
                        ),
                      ),
                      child: ListviewDataSreen(
                        imagepath: item.image,
                        text: item.title,
                        rating: item.rating,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // ── 5. "Berita Terkini" header ──
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Berita Terkini',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.sp,
                    ),
                  ),
                  Text(
                    'Lihat Semua',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // ── 6. Horizontal news/design list ──
          SliverToBoxAdapter(
            child: SizedBox(
              height: 180.h,
              child: ListView.builder(
                padding: EdgeInsets.only(left: 15.w, bottom: 5.h),
                scrollDirection: Axis.horizontal,
                itemCount: item01.length,
                itemBuilder: (context, index) {
                  final item = item01[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsScreen(item: item),
                        ),
                      ),
                      child: DesignListScreen(
                        imagepath: item.image,
                        text01: item.title,
                        text02: item.text02,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // ── 7. Bottom breathing room ──
          SliverToBoxAdapter(child: SizedBox(height: 30.h)),
        ],
      ),
    );
  }
}
