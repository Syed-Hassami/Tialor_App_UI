import 'package:tailor_app/Src/App/util/Imports/imports.dart';
import 'package:go_router/go_router.dart';

class Approuter {
  Approuter._();
  static const String splash = '/splash';
  static const String signInscreen = '/signInscreen';
  static const String signUpscreen = '/signUpscreen';
  static const String forgetpassword = '/forgetpassword';
  static const String otp = '/otp';
  static const String home = '/home';
  static const String myorder = '/myorder';
  static const String profile = '/profileScreen';
  static const String clientdetails = '/clientdetails';
  static const String productdetails = '/productdetails';
  static const String summaryscreen01 = '/summaryscreen01';
  static const String summaryscreen02 = '/summaryscreen02';
  static const String paymentDone = '/paymentdone';
  static const String paymentconfirmed = '/paymentconfirmed';
  static const String buttomNavBar = '/buttomNavBar';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: Approuter.splash,
        builder: (context, state) => Splashscreen(),
      ),
      GoRoute(
        path: Approuter.signInscreen,
        builder: (context, state) => LoginScreen(),
      ),
      GoRoute(
        path: Approuter.signUpscreen,
        builder: (context, state) => SignUpScreen(),
      ),
      GoRoute(path: Approuter.otp, builder: (context, state) => OtpScreen()),
      GoRoute(path: Approuter.home, builder: (context, state) => HomeScreen()),
      GoRoute(
        path: Approuter.myorder,
        builder: (context, state) => MyOrderScreen(),
      ),
      GoRoute(
        path: Approuter.profile,
        builder: (context, state) => ProfileScreen(),
      ),
      GoRoute(
        path: Approuter.clientdetails,
        builder: (context, state) {
          final item = state.extra as ItemsModel; // receive data
          return ClientProfileScreen(item: item);
        },
      ),
      GoRoute(
        path: Approuter.productdetails,
        builder: (context, state) {
          final item = state.extra as ItemsModel;
          return ProductDetailsScreen(item: item);
        },
      ),
      GoRoute(
        path: Approuter.summaryscreen01,
        builder: (context, state) => SummaryScreen(
          cartItems: CartController.instance.cartItems.value,
          totalPrice: CartController.instance.totalPrice,
        ),
      ),
      GoRoute(
        path: Approuter.summaryscreen02,
        builder: (context, state) => PaymentScreen(),
      ),
      GoRoute(
        path: Approuter.paymentDone,
        builder: (context, state) => PaymentDone(),
      ),
      GoRoute(
        path: Approuter.paymentconfirmed,
        builder: (context, state) => PaymentConfirmed(),
      ),
      GoRoute(
        path: Approuter.buttomNavBar,
        builder: (context, state) => ButtomNavBar(),
      ),
      GoRoute(
        path: Approuter.forgetpassword,
        builder: (context, state) => Forgetscreen(),
      ),
    ],
  );
}
