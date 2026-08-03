import 'package:flutter/material.dart';
import 'package:foodiez/admin_app/screens/fetched_food_data.dart';
import 'package:foodiez/admin_app/screens/login_screen.dart';
import 'package:foodiez/admin_app/screens/sign_up_screen.dart';
import 'package:foodiez/constants/route_names.dart';
import 'package:foodiez/firebase/firebase_service_call.dart';
import 'package:foodiez/methods/shared_prefences.dart';
import 'package:foodiez/screens/catagories.dart';
import 'package:foodiez/screens/checkout_screen.dart';
import 'package:foodiez/screens/forget_password.dart';
import 'package:foodiez/screens/inside_catagories.dart';
import 'package:foodiez/screens/bascket.dart';
import 'package:foodiez/screens/login_screen.dart';
import 'package:foodiez/screens/select_location_screen.dart';
import 'package:foodiez/screens/signUp_screen.dart';
import 'admin_app/screens/fetched_inside_foods.dart';
import 'screens/previous_orders.dart';


class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.catagories:
        return MaterialPageRoute(
          builder: (_) => const Catagories(),
          settings: settings
        );
      case RouteNames.insideCatagories:
        return MaterialPageRoute(
          builder: (_) => InsideCatagories(text: '',),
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
          builder: (_) => PrevoiusOrders(),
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
          builder: (_) => SelectLocation(),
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
          builder: (_) => FetchedCatagories(),
          settings: settings,
        );
      case RouteNames.adminInsideCategory:
        return MaterialPageRoute(
          builder: (_) => FetchedInsideCatagories(),
          settings: settings,
        );
      case RouteNames.resetPassword:
        return MaterialPageRoute(
          builder: (_) => ForgotPasswordScreen(),
          settings: settings,
        );
    }
    return null;
  }
}
