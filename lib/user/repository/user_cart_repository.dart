import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:foodiez/user/viewmodels/local_data_saver.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../../models/food_model.dart';

class UserCartRepository  {
  static int addedPrice = 0;
  final LocalStorageService storage;
  UserCartRepository(this.storage);
  List<FoodModel> _foodItems = [];

  List<FoodModel> get foodItems => _foodItems;

  int get totalPrice => addedPrice;



  Future<void> addFoodItem(FoodModel newFood) async {
    List<String> serializedList = await LocalStorageService.getList();
    bool itemExists = false;

    for (int i = 0; i < serializedList.length; i++) {
      Map<String, dynamic> decodedItem = jsonDecode(serializedList[i]);
      if (decodedItem['name'] == newFood.name) {
        addedPrice += int.parse(newFood.price);
        LocalStorageService.savePrice(addedPrice);
        decodedItem['count']++;
        serializedList[i] = jsonEncode(decodedItem);
        itemExists = true;
        break;
      }
    }
    if (!itemExists) {
      addedPrice += int.parse(newFood.price);
      LocalStorageService.savePrice(addedPrice);
      serializedList.add(jsonEncode(newFood.toMap(newFood)));
    }
    await LocalStorageService.saveList(serializedList);
    await LocalStorageService.savePrice(addedPrice);
    await loadData(); // Refresh in-memory data

  }

  Future<void> removeFromCard(FoodModel newFood) async {
    List<String> serializedList = await LocalStorageService.getList();

    int indexToRemove = serializedList.indexWhere((item) {
      Map<String, dynamic> decodedItem = jsonDecode(item);
      return decodedItem['name'] == newFood.name;
    });

    if (indexToRemove != -1) {
      Map<String, dynamic> decodedItem =
      jsonDecode(serializedList[indexToRemove]);
      if (decodedItem['count'] > 1) {
        decodedItem['count']--;
        addedPrice -= int.parse(newFood.price);
        LocalStorageService.savePrice(addedPrice);
        serializedList[indexToRemove] = jsonEncode(decodedItem);
      } else {
        serializedList.removeAt(indexToRemove);
        addedPrice -= int.parse(newFood.price);
        LocalStorageService.savePrice(addedPrice);
      }
      await LocalStorageService.saveList(serializedList);
      await loadData();
    }
  }

  Future<List<FoodModel>> loadData() async {
    List<String> serializedList = await LocalStorageService.getList();

      _foodItems = serializedList.map((itemString) {
        Map<String, dynamic> json = jsonDecode(itemString);
        return FoodModel.fromMap(json);
      }).toList();
      addedPrice = await LocalStorageService.getPrice();
    return _foodItems;
  }

  Future<void> clearCart() async {
    await LocalStorageService.prefs.remove('foodList');
    await LocalStorageService.prefs.remove('addedPrice');
    addedPrice = 0;
    _foodItems.clear();
  }
}
