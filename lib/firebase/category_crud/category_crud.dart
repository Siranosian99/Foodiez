import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodiez/firebase/firebase_services.dart';

import '../../data/models/catagory_model.dart';

class CategoriesCrud{
  CollectionReference categories =
  FirebaseServices.firestore.collection('Category');

  Future<void> addCategory(String name, String image, String key) async {
    try {
      // 🔎 Check if a category with the same name and key exists
      QuerySnapshot querySnapshot = await categories
          .where('name', isEqualTo: name)
          .where('key', isEqualTo: key)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        print("⚠️ Category already exists!");
        return; // Stop execution if category exists
      }

      // ✅ If no duplicate found, add the new category
      DocumentReference docRef = categories.doc();
      await docRef.set({'name': name, 'imgLink': image, 'key': key});

      print("✅ Category added successfully!");
    } catch (e) {
      print("❌ Error adding category: $e");
    }
  }

  Future<void> updateCategory(
      int index, String name, String imageUrl, String key) async {
    try {
      // Get all categories
      QuerySnapshot snapshot =
      await categories.get();

      // Get document IDs
      List<DocumentSnapshot> docs = snapshot.docs;
      String currentDocId = docs[index].id;

      // Check for duplicate (excluding the current category)
      bool exists = docs.any((doc) =>
      doc.id != currentDocId && doc['name'] == name && doc['key'] == key);

      if (exists) {
        print("Category with same name and key already exists!");
        return;
      }

      // Proceed with update
      await categories
          .doc(currentDocId)
          .update({'name': name, 'imgLink': imageUrl, 'key': key});

      print("Category item updated successfully!");
    } catch (e) {
      print("Error updating category: $e");
    }
  }

  Future<void> deleteCategory(int index) async {
    QuerySnapshot snapshot =
    await categories.get();
    List<String> documentIds = snapshot.docs.map((doc) => doc.id).toList();
    await categories
        .doc(documentIds[index])
        .delete();
  }
  Future<List<CategoryModel>> fetchAllCategories() async {
    try {
      // Fetch all documents from the Category collection
      QuerySnapshot snapshot = await categories
          .orderBy("key", descending: false)
          .get();

      // Map each document to its data
      return snapshot.docs.map((doc) {
        return CategoryModel(
          // Assign document ID
          name: doc['name'],
          // Assuming there’s a 'name' field in the category
          keys: doc['key'],
          image:
          doc['imgLink'], // Assuming there’s a 'key' field in the category
        );
      }).toList();
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }
}