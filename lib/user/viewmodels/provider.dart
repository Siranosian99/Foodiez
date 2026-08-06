import 'package:flutter/foundation.dart';
import 'package:foodiez/user/repository/user_cart_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../models/food_model.dart';
import '../repository/user_cart_repository.dart';
import 'local_data_saver.dart';

class FoodProvider extends ChangeNotifier {
  final UserCartRepository repository;

  FoodProvider(this.repository){
    loadData();
  }

  List<FoodModel> _foodItems = [];

  List<FoodModel> get foodItems => _foodItems;



  Future<void> addFoodItem(FoodModel newFood) async {
    await repository.addFoodItem(newFood);
   await loadData();
   print(_foodItems);
  }

  Future<void> removeFromCard(FoodModel newFood) async {
    await repository.removeFromCard(newFood);
    await loadData();

  }

  Future<void> loadData() async {
    _foodItems = await repository.loadData();
    notifyListeners();
  }

  Future<void> clearCart() async {
   await repository.clearCart();
    _foodItems.clear();
    await loadData();
  }
  int get totalPrice =>
      _foodItems.fold(
        0,
            (sum, item) =>
        sum + int.parse(item.price) * item.count,
      );
}
