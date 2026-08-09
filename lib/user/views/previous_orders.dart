import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/user/viewmodels/request_order_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/constants/my_texts.dart';
import '../../core/date_formater/date_format.dart';

class PreviousOrders extends StatefulWidget {
  const PreviousOrders({super.key});

  @override
  _PreviousOrdersState createState() => _PreviousOrdersState();
}

class _PreviousOrdersState extends State<PreviousOrders> {

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(MyTexts.ordersHistory),
      ),
      body: Consumer<RequestOrderProvider>(builder: (context,provider,child){
        return isLoading
            ? Center(child: CircularProgressIndicator())
            : provider.previousOrders.isEmpty
            ? Center(child: Text("No Orders found."))
            : ListView.builder(
          itemCount: provider.previousOrders.length,
          itemBuilder: (context, index) {
            var item = provider.previousOrders[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                title: SizedBox(
                  width: 12,
                  height: 250,
                  child: ListView.builder(
                    itemCount: item['foodList'].length,
                    itemBuilder: (context, index) {
                      return Text(item['foodList'][index]['name'].toString());
                    },
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Address: ${item['address'] ?? 'No Address'}"),
                    Text(
                      "Order Date: ${formatDate(provider.previousOrders[index]['orderDate'])}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                        backgroundColor: Colors.black,
                      ),
                    )

                  ],
                ),
                trailing: Text("Total: \$${item['total'] ?? '0'}"),
              ),
            );
          },
        );
      },)
    );
  }
}
