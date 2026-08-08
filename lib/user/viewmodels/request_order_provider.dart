import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/request_order_repository.dart';

import '../../core/notification_manager/notification_service.dart';
import '../../models/food_model.dart';
import '../../models/request_model.dart';
import 'getToken.dart';

class RequestOrderProvider  extends ChangeNotifier {
  final RequestOrderRepository repository;
  RequestOrderProvider(this.repository);
  List<RequestModel> orders = [];
  List<Map<String, dynamic>> previousOrders=[];
  Future<void> requestOrder(
      String comment,
      String totalPrice,
      List<FoodModel> orderedFoodList,
      String name,
      String address,
      bool isReady,
      int status) async {
    await repository.requestOrder(
        comment, totalPrice, orderedFoodList, name, address, isReady, status);
    await NotificationService.sendNotification(
      GetToken.token,
      "Your New Order is Confirmed",
      "Hello $name, your order of $totalPrice֏ has been confirmed!",
    );
  }

  Future<List<RequestModel>> fetchOrders() async {
    orders = await repository.fetchOrders();
    notifyListeners();
    return orders;
  }
  Future<List<Map<String, dynamic>>> fetchOrdersWithId()async{
   previousOrders= await repository.fetchOrdersWithId();
   notifyListeners();
   return previousOrders;
  }
}