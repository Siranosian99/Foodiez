import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../data/models/food_model.dart';

class FoodProvider extends ChangeNotifier {
  static int addedPrice = 0;

  List<FoodModel> _foodItems = [];

  List<FoodModel> get foodItems => _foodItems;

  int get totalPrice => addedPrice;
FoodProvider(){
  loadData();
}
  Future<void> addFoodItem(FoodModel newFood) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> serializedList = prefs.getStringList('foodList') ?? [];
    bool itemExists = false;

    for (int i = 0; i < serializedList.length; i++) {
      Map<String, dynamic> decodedItem = jsonDecode(serializedList[i]);
      if (decodedItem['name'] == newFood.name) {
        addedPrice += int.parse(newFood.price);
        savePrice(addedPrice);
        decodedItem['count']++;
        serializedList[i] = jsonEncode(decodedItem);
        itemExists = true;
        break;
      }
    }
    if (!itemExists) {
      addedPrice += int.parse(newFood.price);
      savePrice(addedPrice);
      serializedList.add(jsonEncode(newFood.toMap(newFood)));
    }

    await prefs.setStringList('foodList', serializedList);
    await savePrice(addedPrice);
    await loadData(); // Refresh in-memory data
    notifyListeners();
  }

  Future<void> removeFromCard(FoodModel newFood) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? serializedList = prefs.getStringList('foodList') ?? [];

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
        savePrice(addedPrice);
        serializedList[indexToRemove] = jsonEncode(decodedItem);
      } else {
        serializedList.removeAt(indexToRemove);
        addedPrice -= int.parse(newFood.price);
        savePrice(addedPrice);
      }
      await prefs.setStringList('foodList', serializedList);
      await loadData(); // Refresh in-memory data
      notifyListeners();
    }
  }

  Future<void> loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? serializedList = prefs.getStringList('foodList');
    if (serializedList != null) {
      _foodItems = serializedList.map((itemString) {
        Map<String, dynamic> json = jsonDecode(itemString);
        return FoodModel(
          count: json['count'],
          name: json['name'],
          price: json['price'],
          menuId: json['menuId'],
          keys: json['keys'],
          description: json['description'],
          discount: json['discount'],
          image: json['image'],
        );
      }).toList();
      addedPrice = await getPrice();
      notifyListeners();
    }
  }

  Future<void> clearCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('foodList');
    await prefs.remove('addedPrice');
    addedPrice = 0;

    _foodItems.clear();
    notifyListeners();
  }

  static Future<void> savePrice(int price) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('addedPrice', price);
  }

  static Future<int> getPrice() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('addedPrice') ?? 0;
  }
}
