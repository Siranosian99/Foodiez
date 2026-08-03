import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../data/models/food_model.dart'; // Import your FoodModel

 class SharedPrefHelper {
  static int addedPrice = 0;

  List<FoodModel> foodItems = [];
  //
  // Future<void> addFoodItem(FoodModel newFood) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   List<String> serializedList = prefs.getStringList('foodList') ?? [];
  //
  //   bool itemExists = false;
  //
  //   for (int i = 0; i < serializedList.length; i++) {
  //     Map<String, dynamic> decodedItem = jsonDecode(serializedList[i]);
  //     if (decodedItem['name'] == newFood.name) {
  //       // Compare by unique identifier
  //       addedPrice += int.parse(newFood.price);
  //       decodedItem['count']++; // Increment count
  //       serializedList[i] = jsonEncode(decodedItem); // Update list
  //       itemExists = true;
  //
  //       // Update local foodItems list
  //       FoodModel updatedFood = FoodModel.fromMap(decodedItem);
  //       int localIndex =
  //           foodItems.indexWhere((item) => item.name == newFood.name);
  //       if (localIndex != -1) {
  //         addedPrice += int.parse(newFood.price);
  //         foodItems[localIndex] = updatedFood;
  //         print("price exit irtem");
  //       }
  //
  //       break;
  //     }
  //   }
  //   if (!itemExists) {
  //     addedPrice += int.parse(newFood.price);
  //     serializedList.add(jsonEncode(newFood.toMap(newFood))); // Add new item
  //     foodItems.add(newFood); // Update local state
  //   }
  //
  //   await prefs.setStringList('foodList', serializedList); // Save changes
  //   await  prefs.setInt('addedPrice', addedPrice);
  // }
  // Future<void> removeFromCard(FoodModel newFood) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   List<String>? serializedList = prefs.getStringList('foodList') ?? [];
  //
  //   // Find the item to remove
  //   int indexToRemove = serializedList.indexWhere((item) {
  //     Map<String, dynamic> decodedItem = jsonDecode(item);
  //     return decodedItem['name'] == newFood.name &&
  //         decodedItem['menuId'] == newFood.menuId; // Match by unique identifier
  //   });
  //
  //   if (indexToRemove != -1) {
  //     // Decrement count or remove item if count reaches 0
  //     Map<String, dynamic> decodedItem =
  //     jsonDecode(serializedList[indexToRemove]);
  //     if (decodedItem['count'] > 1) {
  //       decodedItem['count']--;
  //       removePrice();// Decrement the count
  //       serializedList[indexToRemove] = jsonEncode(decodedItem);
  //     } else {
  //       serializedList.removeAt(indexToRemove);
  //       removePrice();// Remove item if count is 0
  //     }
  //
  //     // Save the updated list back to SharedPreferences
  //     await prefs.setStringList('foodList', serializedList);
  //   }
  // }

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
        return FoodModel(
          count: json['count'],
          name: json['name'],
          // Correct field names
          price: json['price'],
          // Correct field names
          menuId: json['menuId'],
          // Correct field names
          keys: json['keys'],
          // Correct field names
          description: json['description'],
          // Correct field names
          discount: json['discount'],
          // Correct field names
          image: json['image'], // Correct field names
        );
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

// Future<void> removeFoodBasket(FoodModel foodToRemove) async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   List<String>? serializedList = prefs.getStringList('foodList') ?? [];
//   // Remove the item from the in-memory list
//   foodItems.remove(serializedList);
// }
