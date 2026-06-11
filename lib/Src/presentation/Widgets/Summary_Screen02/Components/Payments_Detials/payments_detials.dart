import 'package:tailor_app/Src/App/util/Imports/imports.dart';

class PaymentsCommonTextfield extends StatefulWidget {
  const PaymentsCommonTextfield({
    super.key,
    required this.text,
    required this.imagepath,
  });
  final String text;
  final String imagepath;

  @override
  State<PaymentsCommonTextfield> createState() =>
      _PaymentsCommonTextfieldState();
}

class _PaymentsCommonTextfieldState extends State<PaymentsCommonTextfield> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              widget.text,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
                fontSize: 12.sp,
                color: Appcolors.lightcolorstheme.secondary,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Container(
          height: 50.h,
          width: 350.w,
          decoration: BoxDecoration(
            color: Appcolors.lightcolorstheme.onSecondary,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                blurRadius: 2,
                spreadRadius: 2,
                offset: Offset(1, 2),
                color: Colors.grey,
              ),
            ],
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  widget.imagepath,
                  width: 20.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 10.w),
              SizedBox(
                width: 250.w,
                child: TextField(
                  cursorColor: Appcolors.lightcolorstheme.secondary,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ).paddingHori(25.w);
  }
}
