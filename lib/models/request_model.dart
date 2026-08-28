import 'package:cloud_firestore/cloud_firestore.dart';

import 'food_model.dart';

class RequestModel {
  final int status;
  final String orderId;
  final String address;
  final List<FoodModel> foodList;
  final String name;
  final String uid;
  final String comment;
  final String total;
  final Timestamp orderDate;
  final bool isReady;
  final int amountToPay;

  RequestModel({
    this.status = 0,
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

  // CopyWith
  RequestModel copyWith({
    bool? isReady,
    int? status,
  }) {
    return RequestModel(
      amountToPay: amountToPay,
      status: status ?? this.status,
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
  }

  // Converts RequestModel to Map
  Map<String, dynamic> toMap() {
    return {
      'amountToPay': amountToPay,
      'status': status,
      'orderId': orderId,
      'orderDate': orderDate,
      'address': address,
      'foodList': foodList
          .map((food) => food.toMap(food))
          .toList(),
      'name': name,
      'uid': uid,
      'comment': comment,
      'total': total,
      'isReady': isReady,
    };
  }

  // Creates RequestModel from Map
  factory RequestModel.fromMap(Map<String, dynamic> mapData) {
    return RequestModel(
      amountToPay: mapData['amountToPay'] ?? 0,
      status: mapData['status'] ?? 0,
      orderId: mapData['orderId'] ?? '',
      orderDate: mapData['orderDate'] as Timestamp,
      address: mapData['address'] ?? '',
      foodList: (mapData['foodList'] as List<dynamic>? ?? [])
          .map(
            (foodMap) => FoodModel.fromMap(
          Map<String, dynamic>.from(foodMap),
        ),
      )
          .toList(),
      name: mapData['name'] ?? '',
      uid: mapData['uid'] ?? '',
      comment: mapData['comment'] ?? '',
      total: mapData['total'] ?? '',
      isReady: mapData['isReady'] ?? false,
    );
  }

  // Converts RequestModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'amountToPay': amountToPay,
      'status': status,
      'orderId': orderId,
      'orderDate': orderDate,
      'address': address,
      'name': name,
      'uid': uid,
      'comment': comment,
      'total': total,
      'isReady': isReady,
      'foodList': foodList
          .map((food) => food.toMap(food))
          .toList(),
    };
  }

  // Creates RequestModel from JSON
  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      amountToPay: json['amountToPay'] ?? 0,
      status: json['status'] ?? 0,
      orderId: json['orderId'] ?? '',
      orderDate: json['orderDate'] as Timestamp,
      address: json['address'] ?? '',
      foodList: (json['foodList'] as List<dynamic>? ?? [])
          .map(
            (foodMap) => FoodModel.fromMap(
          Map<String, dynamic>.from(foodMap),
        ),
      )
          .toList(),
      name: json['name'] ?? '',
      uid: json['uid'] ?? '',
      comment: json['comment'] ?? '',
      total: json['total'] ?? '',
      isReady: json['isReady'] ?? false,
    );
  }
}