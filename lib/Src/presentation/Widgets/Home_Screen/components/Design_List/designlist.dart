import 'package:tailor_app/Src/App/util/Imports/imports.dart';

class ProductContainer extends StatelessWidget {
  const ProductContainer({
    super.key,
    required this.imagepath,
    required this.text01,
    required this.text02,
  });
  final String imagepath;
  final String text01;
  final String text02;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      width: 120.w,
      decoration: BoxDecoration(
        color: Appcolors.lightcolorstheme.secondary,
        borderRadius: BorderRadius.circular(25.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 2,
            offset: Offset(0, 1),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
            ),
            child: Image.asset(imagepath, width: 140, fit: BoxFit.fill),
          ).expendedflex(2),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
              border: Border.all(color: Colors.grey),
              color: Colors.white,
            ),
            child: Column(
              children: [
                Text(
                  text01,
                  style: GoogleFonts.titilliumWeb(
                    fontWeight: FontWeight.bold,
                    fontSize: 9,
                  ),
                ),
                Align(
                  alignment: AlignmentGeometry.bottomLeft,
                  child: Text(
                    'News',
                    style: GoogleFonts.titilliumWeb(
                      fontWeight: FontWeight.w600,
                      fontSize: 10.sp,
                      color: const Color.fromARGB(255, 228, 179, 2),
                    ),
                  ).paddingHori(10.h),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.access_time_rounded, size: 14),
                    SizedBox(width: 5.w),
                    Text(
                      text02,
                      style: GoogleFonts.titilliumWeb(
                        fontWeight: FontWeight.w600,
                        fontSize: 9.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ).expendedflex(1),
        ],
      ),
    );
  }
}
