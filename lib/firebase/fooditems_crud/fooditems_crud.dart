import 'package:cloud_firestore/cloud_firestore.dart';

import '../../data/models/food_model.dart';
import '../firebase_services.dart';

class FoodItemsCrud{

CollectionReference foods =
FirebaseServices.firestore.collection('Foods');

Future<void> addFoodItem(
    int count,
    String menuId,
    String name,
    String description,
    String image,
    String price,
    String discount,
    String key) async {
  try {
    QuerySnapshot snapshot = await foods.where('name', isEqualTo: name).get();
    // List<String> documentIds = snapshot.docs.map((doc) => doc.id).toList();
    if (snapshot.docs.isNotEmpty) {
      print("Food already Exit");
      return;
    }
    // DocumentReference docRef=foods.doc();
    // await foods.add({
    //   'count': count,
    //   'name': name,
    //   'description': description,
    //   'image': image,
    //   'price': price,
    //   'discount': discount,
    //   'keys': key,
    //   'menuId': menuId,
    // });
    print("Food item updated successfully!");
  } catch (e) {
    print("Error updating food item: $e");
  }
}
Future<void> updateFoodItem(int index, String name, String description,
    String imageUrl, String price, String discount, String key) async {
  try {

    QuerySnapshot snapshot =
    await foods.get();
    List<String> documentIds = snapshot.docs.map((doc) => doc.id).toList();
    if(snapshot.docs.isNotEmpty){
      print("FOod Already Exit");
    }

    await foods
        .doc(documentIds[index])
        .update({
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'price': price,
      'discount': discount,
      'keys': key
    });
    print("Food item updated successfully!");
  } catch (e) {
    print("Error updating food item: $e");
  }
}

Future<void> deleteFoodItem(int index) async {
  QuerySnapshot snapshot =
  await foods.get();
  List<String> documentIds = snapshot.docs.map((doc) => doc.id).toList();
  await FirebaseFirestore.instance
      .collection('Foods')
      .doc(documentIds[index])
      .delete();
}

Future<List<FoodModel>> fetchAllFoods(String key) async {
  try {
    // Fetch all documents with the matching key
    QuerySnapshot snapshot = await foods
        .where("keys", isEqualTo: key)
        .get();

    // Map each document to its data
    return snapshot.docs.map((doc) {
      return FoodModel(
        name: doc['name'],
        // Assuming there’s a 'name' field in food
        price: doc['price'],
        // Assuming there’s a 'price' field in food
        keys: doc['keys'],
        description: doc['description'],
        discount: doc['discount'],
        image: doc['image'],
        menuId: doc['menuId'],
        count: doc['count'], // Assuming there’s a 'keys' field in food
      );
    }).toList();
  } catch (e) {
    print('Errssor fetching foods: $e');
    return [];
  }
}}