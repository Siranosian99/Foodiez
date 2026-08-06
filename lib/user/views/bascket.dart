import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:foodiez/firebase/firebase_service_call.dart';
import 'package:foodiez/user/viewmodels/shared_prefences.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../viewmodels/provider.dart';
import '../widgets/chechout_container.dart';

class BasketScreen extends StatefulWidget {
  const BasketScreen({super.key});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FoodProvider>(builder: (context, provider, child) {
      return Scaffold(
          appBar: AppBar(
            iconTheme: IconThemeData(color: Colors.amber),
            actions: [
              IconButton(
                  onPressed: () {
                    provider.clearCart();
                  },
                  icon: Icon(
                    Icons.delete,
                    color: Colors.amber,
                  ))
            ],
            title: const Text(
              "Your Basket",
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            backgroundColor: Colors.black,
            centerTitle: true,
            elevation: 0,
          ),
          body: Column(
            children: [
              provider.foodItems.isEmpty
                  ? Expanded(child: Image.asset('assets/images/no.png'))
                  :
                  // Basket items list (Static Example)
                  Expanded(
                      child: ListView.builder(
                        itemCount: provider
                            .foodItems.length, // Replace with actual item count
                        itemBuilder: (context, index) {
                          return Card(
                            key: ValueKey(provider.foodItems[index].name),
                            margin: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 6.0,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  // Product Image
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      provider.foodItems[index].image,
                                      // Replace with actual image
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  // Product Info
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          provider.foodItems[index].name,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          provider.foodItems[index].price,
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.green[700],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Quantity & Actions
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Quantity Buttons
                                      Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(
                                              Icons.remove,
                                              color: Colors.red,
                                            ),
                                            onPressed: () {
                                              provider.removeFromCard(
                                                  provider.foodItems[index]);
                                            },
                                          ),
                                          Text(
                                            provider.foodItems[index].count
                                                .toString(),
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.add,
                                              color: Colors.green,
                                            ),
                                            onPressed: () {
                                              provider.addFoodItem(
                                                  provider.foodItems[index]);
                                              // SharedPrefHelper()
                                              //     .addFoodItem(widget.order[index]);
                                            },
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
              CheckoutContainer()
            ],
          ) // Pass callback
          );
    });
  }
}
