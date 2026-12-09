import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:foodiez/admin/views/login_screen.dart';
import 'package:foodiez/firebase/admin_crud/admin_crud.dart';
import 'package:foodiez/firebase/firebase_services.dart';
import 'package:foodiez/firebase/fooditems_crud/fooditems_crud.dart';
import 'package:foodiez/firebase/login_signup_crud/login_signup_crud.dart';
import 'package:foodiez/firebase/orders_crud/orders_crud.dart';
import 'package:foodiez/firebase/users_crud/user_crud.dart';
import 'package:foodiez/admin/repository/admin_crud_repository.dart';
import 'package:foodiez/user/repository/auth_repository.dart';
import 'package:foodiez/user/repository/category_repository.dart';
import 'package:foodiez/user/repository/food_item_repository.dart';
import 'package:foodiez/user/repository/request_order_repository.dart';
import 'package:foodiez/user/repository/service_repository.dart';
import 'package:foodiez/user/repository/user_cart_repository.dart';
import 'package:foodiez/admin/viewmodels/admin_crud_provider.dart';
import 'package:foodiez/user/viewmodels/auth_provider.dart';
import 'package:foodiez/user/viewmodels/category_provider.dart';
import 'package:foodiez/user/viewmodels/food_item_provider.dart';
import 'package:foodiez/user/viewmodels/local_data_saver.dart';
import 'package:foodiez/user/viewmodels/request_order_provider.dart';
import 'package:foodiez/user/viewmodels/service_provider.dart';
import 'package:foodiez/user/views/login_screen.dart';
import 'package:foodiez/user/viewmodels/provider.dart';
import 'package:foodiez/user/views/online_payment_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'admin/views/orders_screen.dart';
import 'admin/views/panel_menu.dart';
import 'app_route.dart';
import 'core/map/map_layer.dart';
import 'core/notification_manager/notification_shower.dart';
import 'firebase/category_crud/category_crud.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
  // Stripe.publishableKey =
  //     "pk_test_51QmTL1RvSQrfUFCzuvjt3P6wgpETmCWSW37puuQjisjb5bPrC9wJX57nPrvnh7JisTEe4jh8FlM672fFwTWwVPpD00QcKbitE0";
  await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyDLSn2yiRCSBbcicIuQFhPH1iz6Hu888q0",
          appId: "1:133206098111:android:7047c195530c171379460a",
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
          ChangeNotifierProvider(
            create: (_) => AdminCrudProvider(AdminCrudRepository(AdminCrud())),
          ),
          ChangeNotifierProvider( 
            create: (_) => UserAuthProvider((UserAuthRepository(UserCrud(),LoginSignUpCrud()))),
          ),
          ChangeNotifierProvider(
            create: (_) => RequestOrderProvider(RequestOrderRepository(OrdersCrud())),
          ),
          ChangeNotifierProvider(
            create: (_) => ServiceProvider(ServiceRepository(FirebaseServices())),
          ),
          ChangeNotifierProvider(
            create: (_) => FoodItemProvider(FoodItemRepository(FoodItemsCrud())),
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
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      debugShowCheckedModeBanner: false,
      home: LoginSignup(),
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
