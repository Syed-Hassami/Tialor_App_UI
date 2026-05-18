import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/data/Buttom_Nav_Bar/buttomnavbar.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/presentation/Profile_Screen/tiles/Profile_Edit_Button/profile_edit_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Profile',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 15.sp,
                  color: Appcolors.lightcolorstheme.secondary,
                ),
              ),
              centerTitle: true,
              background: Row(children: [
              ],),
            ),
            snap: true,
            floating: true,
            pinned: true,
            // stretch: true,
            // toolbarHeight: 50,
            expandedHeight: 150,
            scrolledUnderElevation: 0,
            backgroundColor: Appcolors.lightcolorstheme.primary,
            automaticallyImplyLeading: false,
            leading: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ButtomNavBar()),
                );
              },
              child: Image.asset('assets/arrow.png'),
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

          SliverAppBar(
            backgroundColor: Appcolors.lightcolorstheme.onSecondary,
            automaticallyImplyLeading: false,
            expandedHeight: 190,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 180.h,
                        decoration: BoxDecoration(
                          color: Appcolors.lightcolorstheme.onSecondary,
                        ),
                      ),
                      Container(
                        height: 100.h,
                        decoration: BoxDecoration(
                          color: Appcolors.lightcolorstheme.primary,
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Image.asset(
                            'assets/profileImage.png',
                            height: 110,
                          ),
                        ),
                      ),
                    ],
                  ),
                  ProfileEditButton(),
                ],
              ),
            ),
          ),
          SliverAppBar(
            stretch: true,
            backgroundColor: Appcolors.lightcolorstheme.onSecondary,
            // toolbarHeight: 165,
            expandedHeight: 165,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
                  Container(
                    height: 50.h,
                    width: 500.w,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(181, 244, 244, 244),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                      child: Text(
                        'Akun',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Image.asset('assets/Aukulisttile01.png'),
                    title: Text(
                      'Akun',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: const Color.fromARGB(255, 117, 115, 115),
                    ),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Image.asset('assets/Aukulisttile02.png'),
                    title: Text(
                      'Privasi',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: const Color.fromARGB(255, 117, 115, 115),
                    ),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Image.asset('assets/Aukulisttile03.png'),
                    title: Text(
                      'Pesanan',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: const Color.fromARGB(255, 117, 115, 115),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverAppBar(
            floating: true,
            backgroundColor: Appcolors.lightcolorstheme.onSecondary,
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
                  Container(
                    height: 50.h,
                    width: 500.w,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(181, 244, 244, 244),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                      child: Text(
                        'Tampilan',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Image.asset('assets/Tamlisttile01.png'),
                    title: Text(
                      'Bahasa',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: const Color.fromARGB(255, 117, 115, 115),
                    ),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Image.asset('assets/Tamlisttile02.png'),
                    title: Text(
                      'Aksesibilitas',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: const Color.fromARGB(255, 117, 115, 115),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverAppBar(
            backgroundColor: Appcolors.lightcolorstheme.onSecondary,
            automaticallyImplyLeading: false,
            expandedHeight: 110,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
                  Container(
                    height: 50.h,
                    width: 500.w,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(181, 244, 244, 244),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                      child: Text(
                        'Dukungan',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Image.asset('assets/Dukunlisttile01.png'),
                    title: Text(
                      'Laporkan masalah',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: const Color.fromARGB(255, 117, 115, 115),
                    ),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Image.asset('assets/Dukunlisttile02.png'),
                    title: Text(
                      'Aksesibilitas',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: const Color.fromARGB(255, 117, 115, 115),
                    ),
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
