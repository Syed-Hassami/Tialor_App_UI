import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tailor_app/Src/data/Common/Comman_Button/comman_button.dart';
import 'package:tailor_app/Src/data/Common/Extensions/extensions.dart';
import 'package:tailor_app/Src/data/Common/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/Src/presentation/Profile_Screen/Components/Proflie_Textfield/profile_textfield.dart';

class EditprofileScreen extends StatefulWidget {
  const EditprofileScreen({super.key});

  @override
  State<EditprofileScreen> createState() => _EditprofileScreenState();
}

class _EditprofileScreenState extends State<EditprofileScreen> {
  final ValueNotifier<File?> imagePicked = ValueNotifier(null);
  final ImagePicker _picked = ImagePicker();
  Future<void> pickImageFromGallary() async {
    final XFile? pickedFile = await _picked.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      imagePicked.value = File(pickedFile.path);
    }
  }

  Future<void> pickImageFromCamera() async {
    final XFile? pickedFile = await _picked.pickImage(
      source: ImageSource.camera,
    );
    if (pickedFile != null) {
      imagePicked.value = File(pickedFile.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,
      body: ValueListenableBuilder<File?>(
        valueListenable: imagePicked,
        builder: (context, value, child) {
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: [
                    StretchMode.blurBackground,
                    StretchMode.zoomBackground,
                    StretchMode.fadeTitle,
                  ],
                ),
                backgroundColor: Appcolors.lightcolorstheme.primary,
                leading: InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Image.asset('assets/arrow.png'),
                ),
                centerTitle: true,
                title: Text(
                  'Profile',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                    color: Appcolors.lightcolorstheme.secondary,
                  ),
                ),
                actions: [
                  InkWell(
                    onTap: () {},
                    child: Image.asset(
                      'assets/profileshare.png',
                      width: 25.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 10.w),
                ],
              ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    value != null
                        ? Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                height: 80.h,
                                decoration: BoxDecoration(
                                  color: Appcolors.lightcolorstheme.primary,
                                ),
                              ),
                              Positioned(
                                top: 30.h,
                                left: 0.w,
                                right: 0.w,
                                child: Center(
                                  child: Image.file(
                                    value,
                                    height: 80,
                                    width: 80,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                height: 90.h,
                                decoration: BoxDecoration(
                                  color: Appcolors.lightcolorstheme.primary,
                                ),
                              ),
                              Positioned(
                                top: 20.h,
                                left: 0.w,
                                right: 0.w,
                                child: Center(
                                  child: Image.asset('assets/profileImage.png'),
                                ),
                              ),
                            ],
                          ),
                    SizedBox(height: 70.h),
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text(
                                'Choose Option',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 17.sp,
                                ),
                              ),
                              content: SizedBox(
                                height: 150.h,
                                child: Column(
                                  children: [
                                    ListTile(
                                      onTap: () async {
                                        await pickImageFromGallary();
                                        context.pop();
                                      },
                                      title: Text('Choose Gallary'),
                                      leading: Icon(Icons.image_rounded),
                                    ),
                                    ListTile(
                                      onTap: () async {
                                        await pickImageFromCamera();
                                        context.pop();
                                      },
                                      title: Text('Choose Camera'),
                                      leading: Icon(Icons.camera_alt),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: SizedBox(
                        height: 20.h,
                        width: 120.w,

                        child: Center(
                          child: Text(
                            'Change Picture',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Username',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          ProfileTextfield(hint: 'Ari_SGT'),
                          SizedBox(height: 15.h),
                          Text(
                            'Email I’d',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          ProfileTextfield(hint: 'arisugianto698@gmail.com'),
                          SizedBox(height: 15.h),
                          Text(
                            'Phone Number',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          ProfileTextfield(hint: '+6285279311524'),
                          SizedBox(height: 15.h),
                          Text(
                            'Password',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          ProfileTextfield(hint: 'Password'),
                          SizedBox(height: 50),
                          CommonButton(ontap: () {}, text: 'Update'),
                          SizedBox(height: 50),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
