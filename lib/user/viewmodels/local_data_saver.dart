import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../models/food_model.dart'; // Import your FoodModel
class LocalStorageService {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> savePrice(int price) async {
    await prefs.setInt('addedPrice', price);
  }

  static Future<int> getPrice() async {
    return prefs.getInt('addedPrice') ?? 0;
  }
  static Future<void> saveList(List<String> data) async {
     prefs.setStringList('foodList', data);
  }
  static Future<List<String>>getList() async{
    List<String> serializedList = prefs.getStringList('foodList') ?? [];
    return serializedList;
  }
}




class SharedPrefHelper {
  static int addedPrice = 0;

  List<FoodModel> foodItems = [];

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
    savePrice(addedPrice);
    print(addedPrice);

    await prefs.setStringList('foodList', serializedList);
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
      if (decodedItem['count'] > 0) {
        decodedItem['count']--;
        addedPrice -= int.parse(newFood.price);
        savePrice(addedPrice);
        serializedList[indexToRemove] = jsonEncode(decodedItem);
        print(addedPrice);
      } else {
        serializedList.removeAt(indexToRemove);
        addedPrice -= int.parse(newFood.price);
        savePrice(addedPrice);
        print(addedPrice); // Decrement price
      }
      savePrice(addedPrice);
      await prefs.setStringList('foodList', serializedList);
    }
  }

  Future<void> saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Serialize the food items list to JSON strings
    List<String> serializedList = foodItems.map((item) {
      return jsonEncode({
        'count': item.count,
        'name': item.name,
        'price': item.price,
        'menuId': item.menuId,
        'keys': item.keys,
        'description': item.description, // Add the description
        'discount': item.discount, // Add the discount
        'image': item.image, // Add the image
      });
    }).toList();
    print("saved");
    print(foodItems);
    // Save the serialized list and the total price in SharedPreferences
    await prefs.setStringList('foodList', serializedList);
  }

  // Load food items and total price from SharedPreferences
  Future<List<String>?> loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? serializedList = prefs.getStringList('foodList');
    // If the serialized list is not null, decode it back into FoodModel objects
    if (serializedList != null) {
      foodItems = serializedList.map((itemString) {
        Map<String, dynamic> json = jsonDecode(itemString);
        return FoodModel.fromMap(json);
      }).toList();

      print('Loaded food items: $foodItems');
    }
    return null;
  }

// Save the price
  static Future<void> savePrice(int price) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('addedPrice', price);
  }


// Retrieve the price
  static Future<int> getPrice() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('addedPrice') ?? 0; // Return 0 if no value exists
  }


  Future<void> removePrice() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs
        .remove('addedPrice'); // Remove the value associated with the key
    print("price removed");
  }

  Future<void> clearCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('foodList');
    await prefs.remove('addedPrice');
    addedPrice = 0;
  }

}

