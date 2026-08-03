import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/firebase/firebase_service_call.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/route_names.dart';
import '../data/models/food_model.dart';
import '../data/models/request_model.dart';
import '../methods/fetch_data_byUID_mixin.dart';
import '../methods/navigator_method.dart';
import '../notification_manager/notification_service.dart';
import '../payment_manager/stripe_manager.dart';
import '../state_management/provider.dart';

enum PaymentsMethod { Card, Cash }

extension PaymentsMethodExtension on PaymentsMethod {
  String get displayText {
    switch (this) {
      case PaymentsMethod.Card:
        return "Credit Card";
      case PaymentsMethod.Cash:
        return "Cash Payment";
    }
  }
}

class CheckoutScreen extends StatefulWidget {
  final bool? isReady;
  final int? status;
  CheckoutScreen({this.isReady,this.status});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen>
    with NavigatorMixin, fetchUserById {
  List<FoodModel> foodItems = [];
  TextEditingController location = TextEditingController();
  TextEditingController comment = TextEditingController();
  PaymentsMethod? selectedMethod;
  String selectedAddress = '';
  String errorMessage = '';
  bool cashChecker = false;

  void NavigateAndScaffoldMessenger(){
      navigateTo(RouteNames.catagories);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Order confirmed successfully!')),
      );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    fetchDataByUid();
  }

  @override
  Widget build(BuildContext context) {
    FirebaseCall firebaseCall = FirebaseCall();
    final provider = Provider.of<FoodProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Select Payment Method
            const Text(
              "Select Payment Method",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<PaymentsMethod>(
              value: selectedMethod,
              items: [
                DropdownMenuItem(
                  value: PaymentsMethod.Card,
                  child: Text(PaymentsMethod.Card.displayText),
                ),
                DropdownMenuItem(
                    value: PaymentsMethod.Cash,
                    child: Text(PaymentsMethod.Cash.displayText)),
              ],
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12),
              ),
              onChanged: (PaymentsMethod? value) {
                setState(() {
                  selectedMethod = value;
                });
                if (selectedMethod == PaymentsMethod.Card) {
                  setState(() {
                    cashChecker = false;
                  });
                }
                else if (selectedMethod == PaymentsMethod.Cash) {
                  setState(() {
                    cashChecker = true;
                  });
                }
              },
            ),
            const SizedBox(height: 16),

            // Add Comment
            const Text(
              "Add Comment",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: comment,
              maxLines: 2,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Add a comment...",
              ),
            ),
            const SizedBox(height: 16),

            // Slect Address
            const Text(
              "Enter your address...",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: location,
              readOnly: true,
              onTap: () async {
                final result = await Navigator.pushNamed(
                    context, RouteNames.locationPicker);
                if (result != null) {
                  setState(() {
                    selectedAddress = result as String;
                    location.text = selectedAddress;
                  });
                }
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter your address...",
              ),
            ),
            const SizedBox(height: 16),

            // How much to give courier
            const Text(
              "Amount to give courier",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    readOnly: cashChecker ? false : true,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Enter amount",
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Text("֏ AMD ", style: TextStyle(fontSize: 16)),
              ],
            ),
            Text(
              "Your Order Price:${provider.totalPrice} AMD ֏",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Spacer(),

            // Confirm Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (selectedMethod == PaymentsMethod.Cash) {
                    await firebaseCall.requestOrder(
                        comment.text,
                        provider.totalPrice.toString(),
                        provider.foodItems,
                        userName,
                        selectedAddress,
                        widget.isReady?? false,
                        widget.status?? 0
                    );
                  } else if (selectedMethod == PaymentsMethod.Card) {
                    await PaymentManager().makePayment(
                        provider.totalPrice.toString(),
                        context,
                        comment.text,
                        provider.totalPrice.toString(),
                        provider.foodItems,
                        userName,
                        selectedAddress,
                        widget.isReady?? false,
                        widget.status?? 0
                    );
                  }
                  await provider.clearCart();
                  NavigateAndScaffoldMessenger();
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Confirm"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
