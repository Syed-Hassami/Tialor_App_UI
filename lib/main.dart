import 'package:tailor_app/Src/App/util/Imports/imports.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        //main widget which is controll our whole app design
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: Approuter.router,
        );
      },
    );
  }
}
