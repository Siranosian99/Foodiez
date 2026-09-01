import 'package:flutter/material.dart';
import 'package:foodiez/core/payment_manager/stripe_manager.dart';

import '../../core/constants/my_texts.dart';

class OnlinePaymentScreen extends StatelessWidget {
  int amount;
   OnlinePaymentScreen({super.key,required this.amount});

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
                    final orderId =
                        'ORDER_${DateTime.now().millisecondsSinceEpoch}';
                   await  PaymentManager().paymentOpen('2',amount);
                   await PaymentManager().checkPayment('2');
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
