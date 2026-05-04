import 'package:flutter/material.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class Imagetiles extends StatefulWidget {
  const Imagetiles({super.key, required this.child});
  final Widget child;

  @override
  State<Imagetiles> createState() => _ImagetilesState();
}

class _ImagetilesState extends State<Imagetiles> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Appcolors.lightcolorstheme.primary,
      ),
      child: widget.child,
    );
  }
}
