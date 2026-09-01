import 'package:flutter/material.dart';
import 'package:foodiez/admin/views/fetched_food_data.dart';
import 'package:foodiez/admin/views/login_screen.dart';
import 'package:foodiez/admin/views/sign_up_screen.dart';
import 'package:foodiez/core/map/map_layer.dart';
import 'package:foodiez/user/views/catagories.dart';
import 'package:foodiez/user/views/checkout_screen.dart';
import 'package:foodiez/user/views/forget_password.dart';
import 'package:foodiez/user/views/inside_catagories.dart';
import 'package:foodiez/user/views/bascket.dart';
import 'package:foodiez/user/views/login_screen.dart';
import 'package:foodiez/user/views/online_payment_screen.dart';
import 'package:foodiez/user/views/signUp_screen.dart';
import 'admin/views/fetched_inside_foods.dart';
import 'core/constants/route_names.dart';
import 'user/views/previous_orders.dart';


class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.catagories:
        return MaterialPageRoute(
          builder: (_) => const Categories(),
          settings: settings
        );
      case RouteNames.insideCatagories:
        final name = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => InsideCatagories(categoryKey: name,),
          settings: settings,
        );
      case RouteNames.bascket:
        return MaterialPageRoute(
          builder: (_) => BasketScreen(),
          settings: settings,
        );
      case RouteNames.checkOut:
        return MaterialPageRoute(
          builder: (_) => CheckoutScreen(),
          settings: settings,
        );
      case RouteNames.prevoiusOrder:
        return MaterialPageRoute(
          builder: (_) => PreviousOrders(),
          settings: settings,
        );
      case RouteNames.login:
        return MaterialPageRoute(
          builder: (_) =>  LoginSignup(),
          settings: settings,
        );
      case RouteNames.signUp:
        return MaterialPageRoute(
          builder: (_) => const SignUpScreen(),
          settings: settings,
        );
      case RouteNames.locationPicker:
        return MaterialPageRoute(
          builder: (_) => MapLayer(),
          settings: settings,
        );
      case RouteNames.adminLogin:
        return MaterialPageRoute(
          builder: (_) => AdminLogin(),
          settings: settings,
        );
      case RouteNames.adminCreate:
        return MaterialPageRoute(
          builder: (_) => AdminCreate(),
          settings: settings,
        );
      case RouteNames.adminCategory:
        return MaterialPageRoute(
          builder: (_) => FetchedCategories(),
          settings: settings,
        );
      case RouteNames.adminInsideCategory:
        final name = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => FetchedInsideCategories(categoryName: name),
          settings: settings,
        );
      case RouteNames.resetPassword:
        return MaterialPageRoute(
          builder: (_) => ForgotPasswordScreen(),
          settings: settings,
        );
      case RouteNames.onlinePayment:
        final amount = settings.arguments as int;

        return MaterialPageRoute(
          builder: (_) => OnlinePaymentScreen(
            amount: amount,
          ),
          settings: settings,
        );
    }
    return null;
  }
}
