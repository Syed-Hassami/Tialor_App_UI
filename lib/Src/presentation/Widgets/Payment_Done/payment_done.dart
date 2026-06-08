

import 'package:tailor_app/Src/App/util/Imports/imports.dart';

class PaymentDone extends StatefulWidget {
  const PaymentDone({super.key});

  @override
  State<PaymentDone> createState() => _PaymentDone();
}

class _PaymentDone extends State<PaymentDone> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 5), () {
      context.pushReplacement(PaymentConfirmed());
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
