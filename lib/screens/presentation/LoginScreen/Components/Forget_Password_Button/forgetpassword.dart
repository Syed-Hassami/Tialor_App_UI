import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class ForgetButton extends StatefulWidget {
  const ForgetButton({super.key, required this.ontap});
  final VoidCallback ontap;

  @override
  State<ForgetButton> createState() => _ForgetButtonState();
}

class _ForgetButtonState extends State<ForgetButton> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.ontap,
      child: Text(
        'Forget Password ?',
        style: GoogleFonts.outfit(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: Appcolors.lightcolorstheme.onSurface,
        ),
      ),
    );
  }
}
