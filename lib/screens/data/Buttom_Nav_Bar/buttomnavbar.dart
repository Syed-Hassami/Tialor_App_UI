import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/Home_Screen/home.dart';
import 'package:tailor_app/screens/presentation/My_Order/my_order_screen.dart';
import 'package:tailor_app/screens/presentation/Profile_Screen/profile_screen.dart';

class ButtomNavBar extends StatefulWidget {
  const ButtomNavBar({super.key});
  @override
  State<StatefulWidget> createState() => _ButtomNavBar();
}

class _ButtomNavBar extends State<ButtomNavBar> {
  int selectedindex = 0;
  List screens = [HomeScreen(), MyOrderScreen(), ProfileScreen()];
  void Function(int)? onTap(int index) {
    setState(() {
      selectedindex = index;
    });
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedindex,
        onTap: onTap,
        backgroundColor: Appcolors.lightcolorstheme.onSecondary,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/buttomhomepage.png',
              color: selectedindex == 0 ? Colors.greenAccent : Colors.grey,
              width: 30.w,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/buttomtailoring.png',
              color: selectedindex == 1 ? Colors.greenAccent : Colors.grey,
              width: 40.w,
            ),
            label: 'Order',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/bottomprofil.png',
              color: selectedindex == 2 ? Colors.greenAccent : Colors.grey,
              width: 30.w,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
