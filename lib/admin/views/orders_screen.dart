import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/models/request_model.dart';
import 'package:foodiez/user/viewmodels/service_provider.dart';
import 'package:foodiez/user/viewmodels/timer_for_orders.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/notification_manager/notification_service.dart';
import '../../user/viewmodels/getToken.dart';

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

          // Map Firestore documents to RequestModel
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

class OrderCard extends StatefulWidget {
  final RequestModel order;

  OrderCard({required this.order});

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> with TimerMixin {


  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(onPressed: () {}, icon: Icon(Icons.print)),
            Text("Order ID: ${widget.order.orderId}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text("Customer: ${widget.order.name}",
                style: TextStyle(fontSize: 16)),
            Text("Location: ${widget.order.address}",
                style: TextStyle(fontSize: 16)),
            Text("Total Price: \$${widget.order.total}",
                style: TextStyle(fontSize: 16, color: Colors.green)),
            SizedBox(height: 5),
            Text("Timer:$timer"),
            SizedBox(height: 5),
            Text("Order Time: $formattedTime",
                style: TextStyle(fontSize: 14, color: Colors.grey)),
            SizedBox(height: 5),
            Text("Items:", style: TextStyle(fontWeight: FontWeight.bold)),
            ...widget.order.foodList.map((item) => Text("- $item")),
            SizedBox(height: 10),
            Row(
              children: [
                IconButton(
                    onPressed: () async {
                      context.read<ServiceProvider>().toggleIsReady(widget.order.orderId);
                      await NotificationService.sendNotification(
                        GetToken.token,
                        "Hello Again ${widget.order.orderId} Order is Ready",
                        "Your order is On the way with Courier DIKO!",
                      );
                    },
                    icon: FaIcon(
                      FontAwesomeIcons.check,
                      color: widget.order.isReady ? Colors.green : Colors.red,
                    )),
                Text(widget.order.isReady
                    ? "Order is Ready"
                    : "Order is Not Ready"),
                SizedBox(
                  width: 120,
                  height: 150,
                  child: DropdownButtonFormField<PreparingMethod>(
                    value: selectedMethod,
                    items: [
                      DropdownMenuItem(
                        value: PreparingMethod.pending,
                        child: Text(PreparingMethod.pending.displayText),
                      ),
                      DropdownMenuItem(
                          value: PreparingMethod.ready,
                          child: Text(PreparingMethod.ready.displayText)),
                    ],
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    ),
                    onChanged: (PreparingMethod? value) async {
                      selectedMethod = value!;
                      if (selectedMethod == PreparingMethod.pending) {
                        startTimer();
                        await NotificationService.sendNotification(
                          GetToken.token,
                          "Your Order is now on Pending",
                          "We making Your order",
                        );
                      } else if (selectedMethod == PreparingMethod.ready) {
                        stopTimer();
                        await NotificationService.sendNotification(
                          GetToken.token,
                          "Hello Again ${widget.order.orderId} Order is Ready",
                          "Your order is On the way with Courier DIKO!",
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: selectedMethod == PreparingMethod.pending
                    ? Colors.red
                    : Colors.green,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: Text(
                selectedMethod?.toString().split('.').last ?? "Status",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: selectedMethod == PreparingMethod.pending
                      ? Colors.green
                      : Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            if (widget.order.comment.isNotEmpty) ...[
              SizedBox(height: 10),
              Divider(),
              Text("User Comment:",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text(widget.order.comment,
                  style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
            ],
          ],
        ),
      ),
    );
  }
}
