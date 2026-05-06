import 'package:flutter/material.dart';
import 'package:tailor_app/screens/data/Resources/Theme/Light_theme/Colors/colors.dart';
import 'package:tailor_app/screens/presentation/Payment_Done/Components/Animated_View/animated_view.dart';
import 'package:tailor_app/screens/presentation/Payment_Done/Payment_Confirmed/payment_confirmed.dart';

class PaymentDone extends StatefulWidget {
  const PaymentDone({super.key});

  @override
  State<PaymentDone> createState() => _PaymentDone();
}

class _PaymentDone extends State<PaymentDone> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(context, createRoute(PaymentConfirmed()));
    });
    super.initState;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Appcolors.lightcolorstheme.primary,
      child: Image.asset('assets/checkicon.png'),
    );
  }
}
