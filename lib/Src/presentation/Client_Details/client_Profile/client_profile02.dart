import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/presentation/Client_Details/Tiles/Rating_Star/rating_star.dart';

class ClientProfile02 extends StatefulWidget {
  const ClientProfile02({super.key});
  @override
  State<StatefulWidget> createState() => _ClientProfile02();
}

class _ClientProfile02 extends State<ClientProfile02> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            toolbarHeight: 100,
            // pinned: true,
            automaticallyImplyLeading: false,
            scrolledUnderElevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image.asset('assets/arrow.png'),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    "Product Details",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      fontSize: 15.sp,
                      color: Appcolors.lightcolorstheme.secondary,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Image.asset(
                    'assets/profileshare.png',
                    width: 25.w,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),
            backgroundColor: Appcolors.lightcolorstheme.primary,
          ),

          SliverAppBar(
            scrolledUnderElevation: 0,
            backgroundColor: Appcolors.lightcolorstheme.primary,
            pinned: true,
            // expandedHeight: 70,
            toolbarHeight: 80,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                          color: const Color.fromARGB(255, 255, 230, 2),
                          width: 2.w,
                        ),
                      ),
                      child: Image.asset('assets/profilelistImage02.png'),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 10.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'El Modiste',
                            style: GoogleFonts.titilliumWeb(
                              fontWeight: FontWeight.bold,
                              fontSize: 20.sp,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Container(
                            height: 30.h,
                            width: 70.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 141, 198, 245),
                            ),
                            child: Row(
                              children: [
                                Text(' '),
                                Image.asset(
                                  'assets/check.png',
                                  width: 20.w,
                                  fit: BoxFit.cover,
                                ),
                                Text(
                                  ' Verfied',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 8.sp,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Row(
                            children: [
                              Image.asset(
                                'assets/star.png',
                                width: 20.w,
                                fit: BoxFit.cover,
                              ),
                              Text(' | '),
                              Text(
                                'Home Service',
                                style: GoogleFonts.titilliumWeb(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10.sp,
                                ),
                              ),
                              Text(' | '),
                              Text(
                                'Drof Off',
                                style: GoogleFonts.titilliumWeb(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5.h),
                          Row(
                            children: [
                              Image.asset(
                                'assets/location.png',
                                width: 20,
                                fit: BoxFit.cover,
                              ),
                              Text(
                                ' Pamekasan Jawa Timur',
                                style: GoogleFonts.titilliumWeb(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverAppBar(
            backgroundColor: Appcolors.lightcolorstheme.onSecondary,
            // expandedHeight: 30,
            toolbarHeight: 20,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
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
                    ),
                  ),
                  Divider(height: 20.h, thickness: 2.w),
                ],
              ),
            ),
          ),

          SliverAppBar(
            backgroundColor: Appcolors.lightcolorstheme.onSecondary,
            automaticallyImplyLeading: false,
            expandedHeight: 140,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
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
                    ),
                  ),
                  Divider(height: 20, thickness: 2),
                ],
              ),
            ),
          ),

          SliverAppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Appcolors.lightcolorstheme.onSecondary,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
                  Text(
                    'Jasa Jahit & Permak',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.bold,
                      fontSize: 17.sp,
                    ),
                  ),
                  Text('we will be right back soon'),
                  // SliverList(
                  //   delegate: SliverChildBuilderDelegate((context, index) {
                  //     return Column(
                  //       children: [
                  //         Container(
                  //           height: 70.h,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(20),
                  //             color: Appcolors.lightcolorstheme.primary,
                  //           ),
                  //           child: ListTile(
                  //             onTap: () {},
                  //             title: Text('widget.text1'),
                  //             titleTextStyle: GoogleFonts.titilliumWeb(
                  //               fontWeight: FontWeight.bold,
                  //               fontSize: 16.sp,
                  //               color: Appcolors.lightcolorstheme.surface,
                  //             ),
                  //             subtitle: Text("widget.text2"),
                  //             subtitleTextStyle: GoogleFonts.titilliumWeb(
                  //               fontWeight: FontWeight.w500,
                  //               fontSize: 10.sp,
                  //               color: Appcolors.lightcolorstheme.surface,
                  //             ),
                  //             trailing: Icon(
                  //               Icons.arrow_forward_ios_rounded,
                  //               color: Colors.grey,
                  //             ),
                  //           ),
                  //         ),
                  //         SizedBox(height: 5.h),
                  //       ],
                  //     );
                  //   }),
                  // ),
                ],
              ),
            ),
          ),
          SliverFillRemaining(),
        ],
      ),
    );
  }
}
