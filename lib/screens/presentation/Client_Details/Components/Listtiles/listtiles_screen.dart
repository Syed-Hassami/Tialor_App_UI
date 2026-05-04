import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class ListtilesScreen extends StatefulWidget {
  const ListtilesScreen({
    super.key,
    required this.ontap,
    required this.text1,
    required this.text2,
  });
  final VoidCallback ontap;
  final String text1;
  final String text2;

  @override
  State<ListtilesScreen> createState() => _ListtilesScreenState();
}

class _ListtilesScreenState extends State<ListtilesScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Appcolors.lightcolorstheme.primary,
      ),
      child: ListTile(
        onTap: widget.ontap,
        title: Text(widget.text1),
        titleTextStyle: GoogleFonts.titilliumWeb(
          fontWeight: FontWeight.bold,
          fontSize: 16.sp,
          color: Appcolors.lightcolorstheme.surface,
        ),
        subtitle: Text(widget.text2),
        subtitleTextStyle: GoogleFonts.titilliumWeb(
          fontWeight: FontWeight.w500,
          fontSize: 10.sp,
          color: Appcolors.lightcolorstheme.surface,
        ),
        trailing: Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey),
      ),
    );
  }
}
