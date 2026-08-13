import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/food_item_repository.dart';

import '../../models/food_model.dart';

class FoodItemProvider extends ChangeNotifier {
  final FoodItemRepository repository;
  List<FoodModel> foods = [];
  bool isLoading = true;

  FoodItemProvider(this.repository);

  Future<List<FoodModel>> fetchAllFoods(String key) async {
    foods = await repository.fetchAllFoods(key);
    isLoading = false;
    notifyListeners();
    return foods;
  }

  Future<void> updateFoodItem(String foodId, String name, String description,
      String imageUrl, String price, String discount, String key) async {
    await repository.updateFoodItem(
        foodId, name, description, imageUrl, price, discount, key);
    await fetchAllFoods(key);
  }

  Future<void> deleteFoodItem(int index,String key) async {
    await repository.deleteFoodItem(index);
    await fetchAllFoods(key);
  }

  Future<void> addFoodItem(
      int count,
      String menuId,
      String name,
      String description,
      String image,
      String price,
      String discount,
      String key) async {
    await repository.addFoodItem(
        count, menuId, name, description, image, price, discount, key);
    await fetchAllFoods(key);
  }
}
