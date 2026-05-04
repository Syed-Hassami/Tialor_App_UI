import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class LoginOption extends StatelessWidget {
  const LoginOption({super.key, required this.notifier});
  final ValueNotifier<int> notifier;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, value, child) {
        return SizedBox(
          height: 55,
          width: 330,
          child: Row(
            children: [
              InkWell(
                onTap: () {
                  notifier.value = 0;
                },
                child: Container(
                  height: 55,
                  width: 164,
                  decoration: BoxDecoration(
                    color: value == 0
                        ? Appcolors.lightcolorstheme.error
                        : Appcolors.lightcolorstheme.primary,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                    border: Border.all(
                      color: notifier.value == 0
                          ? Appcolors.lightcolorstheme.error
                          : Appcolors.lightcolorstheme.surface,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Emial',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: notifier.value == 0
                            ? Appcolors.lightcolorstheme.onError
                            : Appcolors.lightcolorstheme.surface,
                      ),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  notifier.value = 1;
                },
                child: Container(
                  height: 55,
                  width: 164,
                  decoration: BoxDecoration(
                    color: value == 1
                        ? Appcolors.lightcolorstheme.error
                        : Appcolors.lightcolorstheme.primary,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                    border: Border.all(
                      color: notifier.value == 1
                          ? Appcolors.lightcolorstheme.error
                          : Appcolors.lightcolorstheme.surface,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Phone Number',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: notifier.value == 1
                            ? Appcolors.lightcolorstheme.onError
                            : Appcolors.lightcolorstheme.surface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
