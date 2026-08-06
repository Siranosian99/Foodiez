import 'package:flutter/material.dart';

import 'package:foodiez/user/viewmodels/shared_prefences.dart';
import 'package:provider/provider.dart';

import '../../core/constants/my_texts.dart';
import '../../core/constants/route_names.dart';
import '../viewmodels/provider.dart';

class CheckoutContainer extends StatelessWidget {

   const CheckoutContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FoodProvider>(builder: (context,provider,child){
    return  Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.blueGrey[50],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8.0,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Total: ${provider.totalPrice}",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              provider.foodItems.isEmpty ? ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                    content: Text(MyTexts.emptyCart),
                    duration: Duration(seconds:5),
                  )):Navigator.pushNamed(
                context,
                RouteNames.checkOut,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: EdgeInsets.symmetric(vertical: 16.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              MyTexts.proceedCheckout,
              style: TextStyle(fontSize: 18,color:Colors.white),
            ),
          ),
        ],
      ),
    );
  });
}}
