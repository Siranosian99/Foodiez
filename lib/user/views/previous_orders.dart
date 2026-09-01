
import 'package:flutter/material.dart';
import 'package:foodiez/user/viewmodels/request_order_provider.dart';

import 'package:provider/provider.dart';

import '../../core/constants/my_texts.dart';
import '../../core/date_formater/date_format.dart';

class PreviousOrders extends StatefulWidget {
  const PreviousOrders({super.key});

  @override
  State<PreviousOrders> createState() => _PreviousOrdersState();
}

class _PreviousOrdersState extends State<PreviousOrders> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RequestOrderProvider>().fetchOrdersWithId();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(MyTexts.ordersHistory),
      ),
      body: Consumer<RequestOrderProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (provider.previousOrders.isEmpty) {
            return const Center(
              child: Text("No Orders found."),
            );
          }

          return ListView.builder(
            itemCount: provider.previousOrders.length,
            itemBuilder: (context, index) {
              final order = provider.previousOrders[index];

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: ListTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: order.foodList.map((food) {
                      return Text(food.name);
                    }).toList(),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Address: ${order.address}",
                      ),
                      Text(
                        "Order Date: ${formatDate(order.orderDate)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.white,
                          backgroundColor: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  trailing: Text(
                    "Total: \$${order.total}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}