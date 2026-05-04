import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogintextField extends StatefulWidget {
  const LogintextField({super.key, required this.hint});
  final String hint;

  @override
  State<LogintextField> createState() => _LogintextFieldState();
}

class _LogintextFieldState extends State<LogintextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      width: 350.w,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: TextField(
        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(10.w),
          hintText: widget.hint,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
