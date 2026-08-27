import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:foodiez/user/viewmodels/request_order_provider.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';


class PaymentManager {
  Map<String, dynamic>? paymentIntent;

  Future<void> makePayment(String amount, BuildContext context,String comment,String totalPrice,List<FoodModel> orderedFoodList,String name,String address,bool isReady,int status) async {
    try {
      // Create payment intent data
      paymentIntent = await createPaymentIntent(amount, 'AMD');
      // initialise the payment sheet setup
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          // Client secret key from payment data
          paymentIntentClientSecret: paymentIntent!['client_secret'],
          googlePay: const PaymentSheetGooglePay(
              // Currency and country code is accourding to India
              testEnv: true,
              currencyCode: "AMD",
              merchantCountryCode: "IN"),
          // Merchant Name
          merchantDisplayName: 'Flutterwings',
          // return URl if you want to add
          // returnURL: 'flutterstripe://redirect',
        ),
      );
      // Display payment sheet
      displayPaymentSheet(context,comment,totalPrice.toString(),orderedFoodList, name, address,isReady,status);
    } catch (e) {
      print("exception $e");

      if (e is StripeConfigException) {
        print("Stripe exception ${e.message}");
      } else {
        print("exception $e");
      }
    }
  }

  displayPaymentSheet(BuildContext context,String comment,String totalPrice,List<FoodModel> orderedFoodList,String name,String address,bool isReady,int status) async {
    try {
      // "Display payment sheet";
      await Stripe.instance.presentPaymentSheet();
      // Show when payment is done
      // Displaying snackbar for it
      if(!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Paid successfully")),
      );
      context.read<RequestOrderProvider>().requestOrder(comment,totalPrice.toString(),orderedFoodList,name, address,isReady,status,12);
      paymentIntent = null;
    } on StripeException catch (e) {
      // If any error comes during payment
      // so payment will be cancelled
      print('Error: $e');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(" Payment Cancelled")),
      );
    } catch (e) {
      print("Error in displaying");
      print('$e');
    }
  }

  createPaymentIntent(String amount, String currency) async {
    try {
      Map<String, dynamic> body = {
        'amount': ((int.parse(amount)) * 100).toString(),
        'currency': currency,
        'payment_method_types[]': 'card',
      };
      var secretKey =
          "sk_test_51QmTL1RvSQrfUFCzzIFRjAesfhlgV26BmFNp0WkLnz3zjp4G7NCOsiPwENw3RPOLCx7df78ZyuqtDHuE8CO857FY00t7WEoscG";
      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $secretKey',
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: body,
      );
      print('Payment Intent Body: ${response.body.toString()}');
      return jsonDecode(response.body.toString());
    } catch (err) {
      print('Error charging user: ${err.toString()}');
    }
  }
}
