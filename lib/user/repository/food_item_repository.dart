import 'dart:core';

import '../../firebase/fooditems_crud/fooditems_crud.dart';
import '../../models/food_model.dart';

class FoodItemRepository {
  final FoodItemsCrud foodItemsCrud;
  List<FoodModel> foods = [];
  FoodItemRepository(this.foodItemsCrud);

  Future<List<FoodModel>> fetchAllFoods(String key) async {
    foods = await foodItemsCrud.fetchAllFoods(key);
    return foods;
  }
  Future<void> updateFoodItem(int index, String name, String description,
      String imageUrl, String price, String discount, String key) async {
    await foodItemsCrud.updateFoodItem(
        index, name, description, imageUrl, price, discount, key);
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