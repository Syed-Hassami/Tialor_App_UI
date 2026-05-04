import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/Profile_Screen/Components/Edit_Profile_Screen/editprofile.dart';

class ProfileEditButton extends StatefulWidget {
  const ProfileEditButton({super.key});

  @override
  State<ProfileEditButton> createState() => _ProfileEditButtonState();
}

class _ProfileEditButtonState extends State<ProfileEditButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => EditprofileScreen()),
        );
      },
      child: Container(
        height: 40.h,
        width: 100.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: Appcolors.lightcolorstheme.surface,
        ),
        child: Center(
          child: Text(
            'Edit Profile',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
              color: Appcolors.lightcolorstheme.onSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
