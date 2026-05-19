import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/Src/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/presentation/Home_Screen/tiles/Small_Container/imagetile.dart';

class WalletContainer extends StatefulWidget {
  const WalletContainer({super.key});

  @override
  State<WalletContainer> createState() => _WalletContainerState();
}

class _WalletContainerState extends State<WalletContainer> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          clipBehavior: Clip.none,
          height: 120.h,
          width: 500.w,
          decoration: BoxDecoration(
            color: Appcolors.lightcolorstheme.primary,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(50.r),
              bottomRight: Radius.circular(50.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Selamat Datang,\n',
                            style: GoogleFonts.titilliumWeb(
                              fontWeight: FontWeight.w500,
                              fontSize: 20.sp,
                              color: Appcolors.lightcolorstheme.surface,
                            ),
                          ),
                          TextSpan(
                            text: 'Ari sugianto',
                            style: GoogleFonts.titilliumWeb(
                              fontWeight: FontWeight.bold,
                              fontSize: 20.sp,
                              color: Appcolors.lightcolorstheme.surface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 80,
                  child: Container(
                    clipBehavior: Clip.none,
                    height: 100.h,
                    width: 300.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Appcolors.lightcolorstheme.onError,
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(186, 217, 214, 214),
                          blurRadius: 2.r,
                          offset: Offset(0, 2.w),
                          spreadRadius: 2.w,
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Saldo :',
                                          style: GoogleFonts.titilliumWeb(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 20.sp,
                                          ),
                                        ),
                                        Text(
                                          ' Rp. 100.000',
                                          style: GoogleFonts.titilliumWeb(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20.sp,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Antar Point',
                                          style: GoogleFonts.titilliumWeb(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                        Text(
                                          '100 point',
                                          style: GoogleFonts.titilliumWeb(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12.sp,
                                            color: Appcolors
                                                .lightcolorstheme
                                                .error,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Column(
                                children: [
                                  Imagetiles(
                                    child: Image.asset('assets/card.png'),
                                  ),
                                  Text(
                                    'Add Saldo',
                                    style: GoogleFonts.titilliumWeb(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10.sp,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 10),
                              Column(
                                children: [
                                  Imagetiles(
                                    child: Image.asset('assets/coin.png'),
                                  ),
                                  Text(
                                    'Get Point',
                                    style: GoogleFonts.titilliumWeb(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
