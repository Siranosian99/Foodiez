import 'package:flutter/material.dart';
import 'package:foodiez/core/payment_manager/stripe_manager.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:provider/provider.dart';

import '../../core/constants/my_texts.dart';
import '../../core/constants/route_names.dart';
import '../viewmodels/navigator_method.dart';
import '../viewmodels/provider.dart';
import '../viewmodels/request_order_provider.dart';

class OnlinePaymentScreen extends StatefulWidget {

  final String totalAmount;
  final int amount;
  final String comment;
  final int status;
   final List<FoodModel> foodItems;
  final String userName;
  final bool isReady;
  final String selectedAddress;

  const OnlinePaymentScreen({
    super.key,
    required this.totalAmount,
    required this.amount,
    required this.comment,
    required this.status,
    required this.foodItems,
    required this.userName,
    required this.isReady,
    required this.selectedAddress,
  });

  @override
  State<OnlinePaymentScreen> createState() => _OnlinePaymentScreenState();
}

class _OnlinePaymentScreenState extends State<OnlinePaymentScreen>with NavigatorMixin {
  final PaymentManager _paymentManager=PaymentManager();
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
    final orderId =
        'ORDER_${DateTime.now().millisecondsSinceEpoch}';
    return Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Text(
                MyTexts.onlinePayment,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  letterSpacing: 0.2,
                ),
              )
            ],
          ),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '💳',
                style: TextStyle(
                  fontSize: 200,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 220,
                height: 55,
                child: ElevatedButton(
                  onPressed: () async {

                   await  _paymentManager.paymentOpen(orderId,widget.amount);
                   await _paymentManager.checkPayment(orderId);
                   final data = await _paymentManager.checkPayment(orderId);
                   if(data == 'completed' ){
                     await requestOrderProvider.requestOrder(
                         widget.totalAmount,
                         widget.comment,
                         widget.foodItems,
                         widget.userName,
                         widget.selectedAddress,
                         widget.isReady,
                         widget.status ,
                         widget.amount);
                   }
                    await providerFood.clearCart();
                    navigateAndShowSuccessMessage();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Pay with Card',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
