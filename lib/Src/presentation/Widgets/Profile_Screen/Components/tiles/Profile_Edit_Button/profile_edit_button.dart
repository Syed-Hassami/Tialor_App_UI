import 'package:tailor_app/Src/App/util/Imports/imports.dart';

class ProfileEditButton extends StatefulWidget {
  const ProfileEditButton({super.key});

  @override
  State<ProfileEditButton> createState() => _ProfileEditButtonState();
}

class _ProfileEditButtonState extends State<ProfileEditButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
    ).inkonTap(() {
      context.pushto(EditprofileScreen());
    });
  }
}
