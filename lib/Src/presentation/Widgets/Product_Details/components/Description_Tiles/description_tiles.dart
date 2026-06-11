import 'package:tailor_app/Src/App/util/Imports/imports.dart';

class DescriptionTiles extends StatelessWidget {
  const DescriptionTiles({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bahan : sutra Baron',
                style: GoogleFonts.titilliumWeb(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.sp,
                ),
              ),
              Text(
                'Ukuran: 2.60 X 1.10',
                style: GoogleFonts.titilliumWeb(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.sp,
                ),
              ),
              Text(
                'Menerima jasa jahit kualitas butik',
                style: GoogleFonts.titilliumWeb(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 15.h),
              Text(
                'DISCLAIMER',
                style: GoogleFonts.titilliumWeb(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 5.h),
              SizedBox(
                width: MediaQuery.sizeOf(context).width - 60,
                child: Text(
                  '1. Produk dalam bentuk kain, baju diatas merupakan ilustrasi yang diciptakan untuk membantu anda mengvisualisasikan hasil akhir kain yang telah dijahitkan.',
                  style: GoogleFonts.titilliumWeb(
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                    textStyle: TextStyle(overflow: TextOverflow.ellipsis),
                  ),
                  maxLines: 5,
                ),
              ),
              SizedBox(height: 10.h),
              SizedBox(
                width: MediaQuery.sizeOf(context).width - 60,
                child: Text(
                  '2. Adanya sedikit perbedaan warna antara foto diatas dengan kain aslinya yang dikarenakan oleh faktor pencahayaan.',
                  style: GoogleFonts.titilliumWeb(
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                    textStyle: TextStyle(overflow: TextOverflow.ellipsis),
                  ),
                  maxLines: 3,
                ),
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ],
      ).paddingOnly(left: 50.w, top: 10.h),
    );
  }
}
