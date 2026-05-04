import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tailor_app/screens/data/Resources/Comman_Button/comman_button.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/Summary_Screen/summary_screen.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});
  @override
  State<StatefulWidget> createState() => _MyOrderScreen();
}

class _MyOrderScreen extends State<MyOrderScreen> {
  List<dynamic> items = List.generate(4, (index) => 'items $index');
  @override
  Widget build(BuildContext contex) {
    return Scaffold(
      backgroundColor: Appcolors.lightcolorstheme.onSecondary,
      appBar: AppBar(
        backgroundColor: Appcolors.lightcolorstheme.primary,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Image.asset('assets/arrow.png'),
        ),
        centerTitle: true,
        title: Text(
          'My Oder',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 15.sp,
            color: Appcolors.lightcolorstheme.secondary,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 130.h,
            decoration: BoxDecoration(
              color: Appcolors.lightcolorstheme.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50.r),
                bottomRight: Radius.circular(50.r),
              ),
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: Image.asset('assets/progress.png'),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return myorderlist();
              },
            ),
          ),
          SizedBox(height: 20.h),
          SizedBox(
            width: 250.w,
            child: Divider(
              thickness: 2,
              color: Appcolors.lightcolorstheme.secondary,
            ),
          ),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total price',
                  style: GoogleFonts.titilliumWeb(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
                Text(
                  'Rp 690.000',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    color: Appcolors.lightcolorstheme.secondary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 30.h),
          CommonButton(
            ontap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SummaryScreen()),
              );
            },
            text: 'Order',
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  //here i create a separate widget for order list
  Widget myorderlist() {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Dismissible(
        key: ValueKey(items),
        direction: DismissDirection.endToStart,
        onDismissed: (direction) async {
          items.remove(items);
        },
        background: Container(
          margin: EdgeInsets.only(left: 10.w, bottom: 15.h),
          alignment: Alignment.centerRight,
          child: Container(
            height: 110.h,
            width: 60.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: Appcolors.lightcolorstheme.secondary,
            ),
            child: IconButton(
              onPressed: () {
                setState(() {
                  items.remove(items);
                });
              },
              icon: Icon(
                Icons.delete_outlined,
                color: Appcolors.lightcolorstheme.onSecondary,
                size: 30,
              ),
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: 20.w, bottom: 15.h),
          child: Container(
            height: 110.h,
            decoration: BoxDecoration(
              color: Appcolors.lightcolorstheme.onSecondary,
              borderRadius: BorderRadius.circular(20.r),
              border: Border(
                top: BorderSide(color: Appcolors.lightcolorstheme.secondary),
              ),
              boxShadow: [
                BoxShadow(
                  blurRadius: 2,
                  spreadRadius: 0.5,
                  offset: Offset(0, 2),
                  color: Colors.grey,
                ),
              ],
            ),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/myoder01.png',
                    width: 90.w,
                    fit: BoxFit.cover,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Batik Furry Tunik Sakura',
                      style: GoogleFonts.titilliumWeb(
                        fontWeight: FontWeight.bold,
                        fontSize: 20.sp,
                      ),
                    ),
                    Text(
                      'Rp 170.000',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: Colors.deepOrangeAccent,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Edit',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                          ),
                        ),
                        SizedBox(width: 125.w),
                        Container(
                          height: 30.h,
                          width: 70.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50.r),
                            color: const Color.fromARGB(235, 244, 173, 59),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.indeterminate_check_box_outlined),
                              SizedBox(width: 5.w),
                              Text('1'),
                              SizedBox(width: 5.w),
                              Icon(Icons.add_box_outlined),
                            ],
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
    );
  }
}
