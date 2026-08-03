import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:foodiez/admin_app/screens/fetched_inside_foods.dart';
import 'package:foodiez/methods/subscribe_topic_mixin.dart';
import 'package:foodiez/notification_manager/notification_topic.dart';
import 'package:foodiez/payment_manager/stripe_manager.dart';
import 'package:foodiez/screens/bascket.dart';
import 'package:foodiez/screens/catagories.dart';
import 'package:foodiez/screens/checkout_screen.dart';
import 'package:foodiez/screens/forget_password.dart';
import 'package:foodiez/screens/login_screen.dart';
import 'package:foodiez/screens/restaurantOrders_screen.dart';
import 'package:foodiez/screens/select_location_screen.dart';
import 'package:foodiez/screens/signUp_screen.dart';
import 'package:foodiez/state_management/provider.dart';
import 'package:foodiez/widgets/card_payment_widget.dart';
import 'package:googleapis/mybusinessaccountmanagement/v1.dart';
import 'package:provider/provider.dart';
import 'admin_app/screens/fetched_food_data.dart';
import 'admin_app/screens/login_screen.dart';
import 'admin_app/screens/orders_screen.dart';
import 'admin_app/screens/panel_menu.dart';
import 'admin_app/screens/user_screen.dart';
import 'app_route.dart';
import 'notification_manager/notification_service.dart';
import 'notification_manager/notification_shower.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey =
      "pk_test_51QmTL1RvSQrfUFCzuvjt3P6wgpETmCWSW37puuQjisjb5bPrC9wJX57nPrvnh7JisTEe4jh8FlM672fFwTWwVPpD00QcKbitE0";
  await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyDLSn2yiRCSBbcicIuQFhPH1iz6Hu888q0",
          appId: "1:133206098111:android:91477eac97bccc2379460a",
          messagingSenderId: "133206098111",
          projectId: "fooddel99"));
    await NotificationHandler.initialize();
  runApp(
    ChangeNotifierProvider(
        create: (_) => FoodProvider(),
        child: Foodiez(
          appRouter: AppRouter(),
        )),
  );
}

class Foodiez extends StatelessWidget {
  final AppRouter appRouter;

   Foodiez({Key? key, required this.appRouter}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginSignup(),
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
