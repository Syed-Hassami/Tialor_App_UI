import 'package:flutter/material.dart';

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
}

extension CenterWidget on Widget {
  Widget center() {
    return Center(child: this);
  }
}

extension SizeWisget on Widget {
  Widget sizebox(double height, double width) {
    return SizedBox(height: height, width: width, child: this);
  }
}
