import 'package:cloud_firestore/cloud_firestore.dart';

import 'food_model.dart';

class RequestModel {
  final int status;
  final String orderId;
  final String address;
  final List<FoodModel> foodList; // Change this to a List<FoodModel>
  final String name;
  final String uid;
  final String comment;
  final String total;
  final Timestamp orderDate;
  final bool isReady;
  final int amountToPay;

  RequestModel({
    this.status=0,
    required this.orderId,
    required this.orderDate,
    required this.address,
    required this.foodList,
    required this.name,
    required this.uid,
    required this.comment,
    required this.total,
    required this.amountToPay,
    this.isReady = false,
  });

  //to change the isReady

  // copyWith method to update isReady
  RequestModel copyWith({bool? isReady}) {
    return RequestModel(
      amountToPay: amountToPay,
      orderId: orderId,
      orderDate: orderDate,
      address: address,
      foodList: foodList,
      name: name,
      uid: uid,
      comment: comment,
      total: total,
      isReady: isReady ?? this.isReady,
    );
  }  // Converts RequestModel to Map
  Map<String, dynamic> toMap() {
    return {
      'amountToPay':amountToPay,
      'status':status,
      'orderId': orderId,
      'address': address,
      'foodList': foodList.map((food) => food.toMap(food)).toList(),
      // Convert list of FoodModel to map
      'name': name,
      'uid': uid,
      'comment': comment,
      'total': total,
      'isReady': isReady
    };
  }

  // Creates a RequestModel from a Map
  factory RequestModel.fromMap(Map<String, dynamic> mapData) {
    return RequestModel(
        amountToPay:mapData['amountToPay'],
        status: mapData['status'],
        orderId: mapData['orderId'],
        orderDate: mapData['orderDate'],
        address: mapData['address'],
        foodList: (mapData['foodList'] as List)
            .map((foodMap) => FoodModel.fromMap(foodMap))
            .toList(),
        // Convert map back to FoodModel
        name: mapData['name'],
        uid: mapData['uid'],
        comment: mapData['comment'],
        total: mapData['total'],
        isReady: mapData['isReady']);
  }

  Map<String, dynamic> toJson() {
    return {
      'amountToPay':amountToPay,
      'status':status,
      'orderId': orderId,
      'orderDate': orderDate,
      'address': address,
      'name': name,
      'uid': uid,
      'comment': comment,
      'total': total,
      'isReady': isReady,
      'foodList': foodList.map((food) => food.toMap(food)).toList(),
      // Convert list of FoodModel to map
    };
  }
}
