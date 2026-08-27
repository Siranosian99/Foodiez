import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:foodiez/firebase/firebase_services.dart';

import '../../admin/views/orders_screen.dart';
import '../../models/food_model.dart';
import '../../models/request_model.dart';

class OrdersCrud {
  CollectionReference orders = FirebaseServices.firestore.collection('Request');
  User? user = FirebaseAuth.instance.currentUser;

  Future<void> updateOrderStatus(
      String orderId, PreparingMethod newStatus) async {
    await FirebaseServices.firestore
        .collection('Request')
        .doc(orderId)
        .update({'status': newStatus.index});
  }

  Future<void> previousOrders(String uid) async {
    try {
      // Query Firestore for documents where 'uid' matches the provided uid
      QuerySnapshot querySnapshot = await orders
          .where('uid', isEqualTo: user?.uid) // Filter documents by uid
          .get();

      // Loop through the documents and print the data
      for (var doc in querySnapshot.docs) {
        print("Document ID: ${doc.id}");
        print("Data: ${doc.data()}");
      }
    } catch (e) {
      print("Error fetching data: $e");
    }
  }

  Future<List<RequestModel>> fetchOrders() async {
    try {
      QuerySnapshot snapshot = await orders.get();

      // Map each document to its data
      return snapshot.docs.map((doc) {
        // Ensure foodList is a List<Map<String, dynamic>>

        return RequestModel(
          amountToPay: doc['amountToPay'],
            orderId: doc['orderId'],
            orderDate: doc['orderDate'],
            address: doc['address'],
            foodList: (doc['foodList'] as List)
                .map((food) => FoodModel.fromMap(food))
                .toList(),
            name: doc['name'],
            uid: doc['uid'],
            comment: doc['status'],
            total: doc['total'],
            isReady: doc['isReady']);
      }).toList();
    } catch (e) {
      print('Error fetching orders: $e');
      return [];
    }
  }

  Future<void> requestOrder(
      String comment,
      String totalPrice,
      List<FoodModel> orderedFoodList,
      String name,
      String address,
      bool isReady,
      int status,
      int amountPay) async {
    try {
      if (user == null) {
        print("NO USER");
        return;
      }
      String? uidtxt = user?.uid;
      String totaltxt = totalPrice.toString();
      String commenttxt = comment;
      // String generateOrderId() {
      //   String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      //   return "ORD$timestamp";
      // }
      // Creating model of list of ordered foods
      Map<String, dynamic> aux = {}; // Initialize as an empty map
      String orderId = "ORD${DateTime.now().millisecond.toString()}";

      // Map each food item to the aux map, using food.name as the key
      orderedFoodList.forEach((food) {
        aux[food.name] = food
            .toMap(food); // Assuming food.toMap() converts the food to a map
      });

      // Create the RequestModel
      RequestModel request = RequestModel(
          amountToPay: amountPay,
          orderId: orderId,
          orderDate: Timestamp.now(),
          address: address,
          name: name,
          uid: uidtxt!,
          comment: commenttxt,
          total: totaltxt,
          foodList: orderedFoodList,
          isReady: isReady,
          status: status);

      // Generate a unique document ID for the order
      String docId = orders.doc().id;

      // Save the request data to Firestore with the unique document ID
      await orders.doc(orderId).set({
        ...request.toJson(),
        'docId': orderId, // Save the orderId as the docId as well
      });

      print('Data added successfully!');
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<List<Map<String, dynamic>>> fetchDataByUid() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("No user is logged in.");
        return [];
      }

      // Query Firestore for documents where 'uid' matches the current user's UID
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('Request')
          .where('uid', isEqualTo: user.uid)
          .get();

      // Loop through the documents and update the requestData list
      List<Map<String, dynamic>> fetchedData = [];
      for (var doc in querySnapshot.docs) {
        fetchedData.add(doc.data() as Map<String, dynamic>);
      }


       return fetchedData;


    } catch (e) {
      print("Error fetching data: $e");
    return [];
    }
  }
}
