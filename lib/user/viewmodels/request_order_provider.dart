import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/request_order_repository.dart';

import '../../core/notification_manager/notification_service.dart';
import '../../models/food_model.dart';
import '../../models/request_model.dart';
import 'getToken.dart';

class RequestOrderProvider extends ChangeNotifier {
  final RequestOrderRepository repository;

  RequestOrderProvider(this.repository) {
    _loadPreviousOrders();
  }

  List<RequestModel> orders = [];
  List<RequestModel> previousOrders = [];
  bool isLoading = false;

  Future<void> _loadPreviousOrders() async {
    try {
      isLoading = true;
      notifyListeners();
      previousOrders = await fetchOrdersWithId();
    }
    catch(e) {
      print('cant get previous orders sorry....');
    }
    finally{
      isLoading=false;
      notifyListeners();
    }
  }

  Future<void> requestOrder(String comment,
      String totalPrice,
      List<FoodModel> orderedFoodList,
      String name,
      String address,
      bool isReady,
      int status,
      int amountPay) async {
    isLoading = true;
    notifyListeners();
    try {
      await repository.requestOrder(
          comment,
          totalPrice,
          orderedFoodList,
          name,
          address,
          isReady,
          status,
          amountPay);
     try{
       await NotificationService.sendNotification(
         GetToken.token,
         "Your New Order is Confirmed",
         "Hello $name, your order of $totalPrice֏ has been confirmed!",
       );
     }catch(e){
       print("error sendding notification");
     }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<List<RequestModel>> fetchOrders() async {
    orders = await repository.fetchOrders();
    notifyListeners();
    return orders;
  }

  Future<List<RequestModel>> fetchOrdersWithId() async {
    previousOrders = await repository.fetchOrdersWithId();
    notifyListeners();
    return previousOrders;
  }
}
