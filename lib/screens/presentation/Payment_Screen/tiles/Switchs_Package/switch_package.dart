import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';

class SwitchPackage extends StatefulWidget {
  const SwitchPackage({super.key, required this.value, required this.onToggle});
  final bool
  value; //when we want ture or false value for that we use bool variable
  final ValueChanged<bool> onToggle;
  //here i used valueChange<bool> because if i want changes on switch so this method is used

  @override
  State<SwitchPackage> createState() => _SwitchPackageState();
}

class _SwitchPackageState extends State<SwitchPackage> {
  bool isOn = false;
  @override
  Widget build(BuildContext context) {
    return FlutterSwitch(
      width: 50,
      height: 25,
      activeColor: Appcolors.lightcolorstheme.secondary,
      value: widget.value,
      onToggle: widget.onToggle,
    );
  }
}
