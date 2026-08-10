import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/models/request_model.dart';
import '../widgets/orders_card.dart';

class OrderScreen extends StatefulWidget {
  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

enum PreparingMethod { pending, ready }

extension PreparingMethodExtension on PreparingMethod {
  String get displayText {
    switch (this) {
      case PreparingMethod.pending:
        return "Pending";
      case PreparingMethod.ready:
        return "Finished";
    }
  }
}

class _OrderScreenState extends State<OrderScreen> {
  final CollectionReference ordersCollection =
      FirebaseFirestore.instance.collection("Request");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("New Orders")),
      body: StreamBuilder<QuerySnapshot>(
        stream:
            ordersCollection.orderBy("orderDate", descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("No orders available"));
          }

          List<RequestModel> orders = snapshot.data!.docs.map((doc) {
            return RequestModel.fromMap(doc.data() as Map<String, dynamic>);
          }).toList();

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              return OrderCard(order: orders[index]);
            },
          );
        },
      ),
    );
  }
}


