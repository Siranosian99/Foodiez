import '../../core/notification_manager/notification_service.dart';
import '../../firebase/orders_crud/orders_crud.dart';
import '../../models/food_model.dart';
import '../../models/request_model.dart';
import '../viewmodels/getToken.dart';

class RequestOrderRepository {
  final OrdersCrud ordersCrud;
  RequestOrderRepository(this.ordersCrud);


  Future<void> requestOrder(
      String comment,
      String totalPrice,
      List<FoodModel> orderedFoodList,
      String name,
      String address,
      bool isReady,
      int status,int amountToPay) async {
    await ordersCrud.requestOrder(
        comment, totalPrice, orderedFoodList, name, address, isReady, status,amountToPay);
    await NotificationService.sendNotification(
      GetToken.token,
      "Your New Order is Confirmed",
      "Hello $name, your order of $totalPrice֏ has been confirmed!",
    );
  }

  Future<List<RequestModel>> fetchOrders() async {
    return   await ordersCrud.fetchOrders();

  }

  Future<List<Map<String, dynamic>>> fetchOrdersWithId()async{
   return await ordersCrud.fetchDataByUid();
  }

}