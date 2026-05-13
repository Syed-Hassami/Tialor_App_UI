import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileListData extends StatefulWidget {
  const ProfileListData({super.key});

  @override
  State<ProfileListData> createState() => _ProfileListDataState();
}

class _ProfileListDataState extends State<ProfileListData> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50.h,
          width: 500.w,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 218, 210, 210),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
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
        Container(
          height: 50.h,
          width: 500.w,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 218, 210, 210),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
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
        Container(
          height: 50.h,
          width: 500.w,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 218, 210, 210),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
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
          leading: Image.asset('assets/Dukunlisttile02.png'),
          title: Text(
            'Ketentuan dan Kebijakan',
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
    );
  }
}
