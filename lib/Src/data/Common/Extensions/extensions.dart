import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension Widgetextension on Widget {
  Widget paddingAll(double value) {
    return Padding(padding: EdgeInsets.all(value), child: this);
  }

  Widget paddingHori(double value) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: value),
      child: this,
    );
  }

  Widget paddingVert(double value) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: value),
      child: this,
    );
  }

  Widget paddingOnly({
    double left = 0,
    double right = 0,
    double top = 0,
    double bottom = 0,
  }) {
    return Padding(
      padding: EdgeInsetsGeometry.only(
        left: left,
        right: right,
        top: top,
        bottom: bottom,
      ),
      child: this,
    );
  }

  Widget center() {
    return Center(child: this);
  }

  Widget sizebox(double height, double width) {
    return SizedBox(height: height, width: width, child: this);
  }
}

//for any kind of ontap function we can do like this
extension Gestureextension on Widget {
  Widget onTap(VoidCallback action) {
    return GestureDetector(onTap: action, child: this);
  }

  Widget onDubleTap(VoidCallback action) {
    return GestureDetector(onDoubleTap: action, child: this);
  }

  Widget onLongPress(VoidCallback action) {
    return GestureDetector(onLongPress: action, child: this);
  }
}

//same as the above but just chnage the name function
extension Inkextension on Widget {
  Widget onTap(VoidCallback action) {
    return InkWell(onTap: action, child: this);
  }
}

// this will ask by sir
extension StringExtension on String {
  Text toText([TextStyle? style]) {
    return Text(this, style: style);
  }
}

extension Capitalwords on String {
  String capitalfirst() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

//how to use extension for int datatype
// extension Numbering on int{
//   int numb(){
//     return in
//   }
// }
//why this is correct ?
extension TimeAndDate on DateTime {
  String currentDT() {
    return DateFormat.yMMMMEEEEd().format(this);
  }
}

//why this is wrong approach?
extension TimeDate on String {
  String currentDtime(DateTime string) {
    return DateFormat.yMMMMEEEEd().format(string);
  }
}

extension Abd on Widget {
  Widget paddingH(double value) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: value),
      child: this,
    );
  }
}

extension PushNavigation on BuildContext {
  void push(Widget page) =>
      Navigator.of(this).push(MaterialPageRoute(builder: (_) => page));
}

extension PopNavigation on BuildContext {
  void pop() {
    Navigator.of(this).pop();
  }
}

extension PushReplacement on BuildContext {
  void pushReplacement(Widget page) {
    Navigator.of(this).pushReplacement(MaterialPageRoute(builder: (_) => page));
  }
}
