import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:foodiez/admin/views/fetched_inside_foods.dart';
import 'package:foodiez/firebase/firebase_service_call.dart';
import 'package:foodiez/user/repository/category_repository.dart';
import 'package:foodiez/user/repository/user_cart_repository.dart';
import 'package:foodiez/user/viewmodels/category_provider.dart';
import 'package:foodiez/user/viewmodels/local_data_saver.dart';
import 'package:foodiez/user/viewmodels/subscribe_topic_mixin.dart';
import 'package:foodiez/user/views/bascket.dart';
import 'package:foodiez/user/views/catagories.dart';
import 'package:foodiez/user/views/checkout_screen.dart';
import 'package:foodiez/user/views/forget_password.dart';
import 'package:foodiez/user/views/login_screen.dart';
import 'package:foodiez/user/views/restaurantOrders_screen.dart';
import 'package:foodiez/user/views/select_location_screen.dart';
import 'package:foodiez/user/views/signUp_screen.dart';
import 'package:foodiez/user/viewmodels/provider.dart';
import 'package:foodiez/user/widgets/card_payment_widget.dart';
import 'package:googleapis/mybusinessaccountmanagement/v1.dart';
import 'package:provider/provider.dart';
import 'admin/views/fetched_food_data.dart';
import 'admin/views/login_screen.dart';
import 'admin/views/orders_screen.dart';
import 'admin/views/panel_menu.dart';
import 'admin/views/user_screen.dart';
import 'app_route.dart';
import 'core/notification_manager/notification_shower.dart';
import 'firebase/category_crud/category_crud.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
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
    MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) =>
                FoodProvider(UserCartRepository(LocalStorageService())),
          ),
          ChangeNotifierProvider(
            create: (_) => CategoryProvider(CategoryRepository(CategoriesCrud())),
          ),
        ],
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
