import 'package:flutter/material.dart';
import 'package:foodiez/user/viewmodels/auth_provider.dart';
import 'package:foodiez/user/viewmodels/request_order_provider.dart';
import 'package:provider/provider.dart';

import '../../core/constants/route_names.dart';
import '../../core/payment_manager/stripe_manager.dart';
import '../../models/food_model.dart';

import '../viewmodels/navigator_method.dart';
import '../viewmodels/provider.dart';

enum PaymentsMethod { Card, Cash }

extension PaymentsMethodExtension on PaymentsMethod {
  String get displayText {
    switch (this) {
      case PaymentsMethod.Card:
        return "Credit Card 💳";
      case PaymentsMethod.Cash:
        return "Cash Payment 💵";
    }
  }
}

class CheckoutScreen extends StatefulWidget {
  final bool? isReady;
  final int? status;

  const CheckoutScreen({
    super.key,
    this.isReady,
    this.status,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> with NavigatorMixin {
  final PaymentManager paymentManager = PaymentManager();
  TextEditingController location = TextEditingController();
  TextEditingController comment = TextEditingController();
  TextEditingController amountPay = TextEditingController();
  final formKey = GlobalKey<FormState>();
  PaymentsMethod? selectedMethod;
  String selectedAddress = '';
  String errorMessage = '';
  bool cashChecker = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    location.dispose();
    comment.dispose();
  }

  void navigateAndShowSuccessMessage() {
    navigateTo(RouteNames.login);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order confirmed successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final requestOrderProvider = context.watch<RequestOrderProvider>();
    final providerFood = context.watch<FoodProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        centerTitle: true,
      ),
      body: Form(
        key: formKey,
        child: Padding(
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
                initialValue: selectedMethod,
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
                    // selectedMethod == PaymentsMethod.Card ? cashChecker== false : cashChecker ==true;

                    if (selectedMethod == PaymentsMethod.Card) {
                      cashChecker = false;
                    } else if (selectedMethod == PaymentsMethod.Cash) {
                      cashChecker = true;
                    }
                  });
                },
              ),
              const SizedBox(height: 16),

              // Add Comment
              const Text(
                "Add Comment",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: comment,
                maxLines: 2,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Add a comment...",
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                "Enter your address...",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter Location!!!';
                  }
                  return null;
                },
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

              const Text(
                "Amount to give courier",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      validator: cashChecker
                          ? (value) {
                              if (value == null || value.isEmpty) {
                                return 'Enter amount';
                              }

                              final amount = int.tryParse(value);

                              if (amount == null) {
                                return 'Enter a valid amount';
                              }

                              if (amount < providerFood.totalPrice) {
                                return 'Check the amount again to pay!!!';
                              }

                              return null;
                            }
                          : null,
                      controller: amountPay,
                      readOnly: cashChecker ? false : true,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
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
                "Your Order Price:${providerFood.totalPrice} AMD ֏",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final providerUserAuth = context.read<UserAuthProvider>();
                    int? amount = int.tryParse(amountPay.text) ?? 0;
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    if (selectedAddress.isEmpty ||
                        selectedMethod == null ||
                        (amount! < providerFood.totalPrice)) {
                      return;
                    }
                    if (selectedMethod == PaymentsMethod.Cash) {
                      await requestOrderProvider.requestOrder(
                          comment.text,
                          providerFood.totalPrice.toString(),
                          providerFood.foodItems,
                          providerUserAuth.user_name,
                          selectedAddress,
                          widget.isReady ?? false,
                          widget.status ?? 0,
                          amount);
                      await providerFood.clearCart();
                      navigateAndShowSuccessMessage();
                    } else if (selectedMethod == PaymentsMethod.Card) {
                      await Navigator.pushNamed(
                        context,
                        RouteNames.onlinePayment,
                        arguments: {
                          'amount': providerFood.totalPrice.toInt(),
                          'comment': comment.text,
                          'status': widget.status ?? 0,
                          'foodItems': providerFood.foodItems,
                          'userName': providerUserAuth.user_name,
                          'isReady': widget.isReady ?? false,
                          'selectedAddress': selectedAddress,
                        },
                      );

                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.yellow,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 24,
                    ),
                    elevation: 4,
                    shadowColor: Colors.yellow.withOpacity(0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: requestOrderProvider.isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Text("Confirm"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
//  SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () async {
//                     int? amount=int.tryParse(amountPay.text);
//                     if (!formKey.currentState!.validate()) {
//                       return;
//                     }
//                     final providerUserAuth = context.read<UserAuthProvider>();
//                     if (selectedAddress.isEmpty ||
//                         selectedMethod == null ||
//                         (amount! < providerFood.totalPrice)) {
//                       return;
//                     }
//                     if (selectedMethod == PaymentsMethod.Cash) {
//                       await requestOrderProvider.requestOrder(
//                           comment.text,
//                           providerFood.totalPrice.toString(),
//                           providerFood.foodItems,
//                           providerUserAuth.user_name,
//                           selectedAddress,
//                           widget.isReady ?? false,
//                           widget.status ?? 0,
//                           amount);
//                     } else if (selectedMethod == PaymentsMethod.Card) {
//                       print("fuck");
//                      await Navigator.pushNamed(
//                           context, RouteNames.onlinePayment);
//                     // await providerFood.clearCart();
//                     // navigateAndShowSuccessMessage();
//                   }},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.black,
//                     foregroundColor: Colors.yellow,
//                     padding: const EdgeInsets.symmetric(
//                       vertical: 16,
//                       horizontal: 24,
//                     ),
//                     elevation: 4,
//                     shadowColor: Colors.yellow.withOpacity(0.3),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                   child: requestOrderProvider.isLoading
//                       ? const SizedBox(
//                           width: 22,
//                           height: 22,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                           ),
//                         )
//                       : const Text("Confirm"),
//                 ),
//               ),
