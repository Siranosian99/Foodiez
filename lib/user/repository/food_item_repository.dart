import 'dart:core';

import '../../firebase/fooditems_crud/fooditems_crud.dart';
import '../../models/food_model.dart';

class FoodItemRepository {
  final FoodItemsCrud foodItemsCrud;
  FoodItemRepository(this.foodItemsCrud);

  Future<List<FoodModel>> fetchAllFoods(String key) async {

    return await foodItemsCrud.fetchAllFoods(key);
  }
  Future<void> updateFoodItem(String foodId, String name, String description,
      String imageUrl, String price, String discount, String key) async {
    await foodItemsCrud.updateFoodItem(
        foodId, name, description, imageUrl, price, discount, key);
  }

  Future<void> deleteFoodItem(int index) async {
    await foodItemsCrud.deleteFoodItem(index);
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
    await foodItemsCrud.addFoodItem(
        count, menuId, name, description, image, price, discount, key);
  }
}