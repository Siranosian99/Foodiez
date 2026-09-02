import 'package:flutter/material.dart';
import 'package:foodiez/core/payment_manager/stripe_manager.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:googleapis/admob/v1.dart';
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

class _OnlinePaymentScreenState extends State<OnlinePaymentScreen>
    with NavigatorMixin, WidgetsBindingObserver {
  late final orderId;
  bool paymentStart = false;
  final PaymentManager _paymentManager = PaymentManager();

  void navigateAndShowSuccessMessage() {
    navigateTo(RouteNames.login);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order confirmed successfully!')),
    );
  }

  @override
  void initState() {
    super.initState();
    orderId = 'ORDER_${DateTime.now().millisecondsSinceEpoch}';
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed && paymentStart) {
      _checkPayment();
    }
  }

  Future<void> _startPayment() async {
    try {
      paymentStart = true;
      final opened = await _paymentManager.paymentOpen(orderId, widget.amount);
      if (!opened) {
        paymentStart = false;
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open payment page'),
          ),
        );
      }
    } catch (e) {
      paymentStart = false;
      return;
    }
  }

  Future<void> _checkPayment() async {
    try {
      final requestOrderProvider = context.read<RequestOrderProvider>();
      final providerFood = context.read<FoodProvider>();
      final success = await _paymentManager.checkPayment(orderId);
      if (!success) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Payment was not completed'),
          ),
        );
        return;
      }
      if (success) {
        await requestOrderProvider.requestOrder(
            widget.totalAmount,
            widget.comment,
            widget.foodItems,
            widget.userName,
            widget.selectedAddress,
            widget.isReady,
            widget.status,
            widget.amount);
        await providerFood.clearCart();
        paymentStart = false;
        if (!mounted) return;
        navigateAndShowSuccessMessage();
      }
    } catch (e) {
      print("error checkPayment $e");
      paymentStart = false;
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    await _startPayment();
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
